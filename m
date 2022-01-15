From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clamd fails to start at boot when no internet acces (like wifi no logged in yet)
Date: Sat, 15 Jan 2022 21:53:59 +0000
Message-ID: <155131.c1013759904@nixpkgs.nixlore.dev>
In-Reply-To: <155131@nixpkgs.nixlore.dev>
References: <155131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155131#issuecomment-1013759904
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we didn't follow the upstream units enough:

https://github.com/Cisco-Talos/clamav/blob/c389dfa4c3af92b006ada4f7595bbc3e6df3f356/freshclam/clamav-freshclam.service.in#L7
