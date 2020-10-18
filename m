From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mopidy-local: init at 3.1.1
Date: Sun, 18 Oct 2020 18:12:11 +0000
Message-ID: <93400.c711348877@nixpkgs.nixlore.dev>
In-Reply-To: <93400@nixpkgs.nixlore.dev>
References: <93400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93400#issuecomment-711348877
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have experience on how these plugins interact with each other? I see we mix and match python2 and python3 there.

I don’t think we do, the packages reference `pythonPackages`, but that is set here: https://github.com/NixOS/nixpkgs/blob/396f3407a28a0ce8ee537d6f4440d3e6cb359570/pkgs/applications/audio/mopidy/default.nix#L11

And the Python there is set to `python3` here: https://github.com/NixOS/nixpkgs/blob/396f3407a28a0ce8ee537d6f4440d3e6cb359570/pkgs/top-level/all-packages.nix#L22111-L22113

So it’s all running with Python 3.

> This commit should be split in two (local-images and local-sqlite)

Done.
