From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry2nix: regression due to change in nixpkgs Python packaging
Date: Thu, 27 Oct 2022 21:01:12 +0000
Message-ID: <198137.c1294057543@nixpkgs.nixlore.dev>
In-Reply-To: <198137@nixpkgs.nixlore.dev>
References: <198137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198137#issuecomment-1294057543
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python does not fail to build on master. 

poetry2nix seems to be affected by the changing forcing the use of toPythonModule. This is in poetry2nix.

Also, I'd appreciate it if you would not assign issues.
