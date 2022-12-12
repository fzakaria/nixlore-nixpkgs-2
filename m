From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Mon, 12 Dec 2022 15:29:16 +0000
Message-ID: <204541.c1346704316@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1346704316
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce it with KDE Falkon. It seems to happen quicker when recording audio, but it also happens when playing audio (though with a few seconds of delay):

 1. Open Falkon
 2. Start recording audio (like on https://mozilla.github.io/webrtc-landing/gum_test.html)
 3. Stop recording
 4. See error message in console and journal

So it seems to be a QtWebEngine problem in general.
