From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: enable with glibc fix
Date: Wed, 11 May 2022 18:56:25 +0000
Message-ID: <169396.c1124179624@nixpkgs.nixlore.dev>
In-Reply-To: <169396@nixpkgs.nixlore.dev>
References: <169396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169396#issuecomment-1124179624
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nicknovitski Do you plan on making a new PR to fix tes3mp ?

No, I defer to you on that.

I did make a brief effort to write a nixos test which verified that for a given tes3mp package, a client would be able to connect to a server, but from the openmw documentation it is not possible on v0.47 to run the game completely without morrowind's data files, and even if I could get a server running in the test, I did not know how to script the client so that it connects to that server, or even how to start the browser on a private network without internet access and still be able to see the test server.
