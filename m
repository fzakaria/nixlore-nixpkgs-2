From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 20:34:08 +0000
Message-ID: <244866.c1646666854@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646666854
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now very much in favor of splitting the module and even the VM test.

There have been multiple occasions where interactions between gitea and forgejo maintainers in nixpkgs haven't really worked out.

And it's probably for the better, to part ways.
At least for now, maybe we can reconsider this in the future.

Edit: I talked to @bendlas in private, and we are now both in favor of splitting. I'll try to start working on it tomorrow, as I think this fairly time-critical. We did not hear from @urandom2 back, yet.
