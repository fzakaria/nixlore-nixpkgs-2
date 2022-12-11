From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Sun, 11 Dec 2022 15:10:11 +0000
Message-ID: <204541.c1345579252@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1345579252
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, though for me it doesn’t only happen when closing a tab, but very periodic (over 2000 coredumps in a day). It is especially frequent when playing video/audio. Each time a segfault occurs, playback resets. That makes qutebrowser almost unusable.

Because this has some connection to audio, maybe it’s relevant that I’m using pipewire (from the logs it looks like you also do, @emmanuelrosa, is that right?)
