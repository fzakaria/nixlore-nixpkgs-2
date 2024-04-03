From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse: use fuse3 as default.
Date: Wed, 03 Apr 2024 03:44:54 +0000
Message-ID: <150502.c2033475175@nixpkgs.nixlore.dev>
In-Reply-To: <150502@nixpkgs.nixlore.dev>
References: <150502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150502#issuecomment-2033475175
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm far more familiar with nix that I was when I originally opened this, this can probably be worked around by providing a fuse2 -> fuse wrapper (and a fuse3 -> fuse wrapper too) around specific packages that need fuse2, I think it makes more sense to default to the newer version and fix old packages, than stay on fuse2 indefinitely. One of the benefits of nix is being able to do this over expecting all software to work with the `fusemount` provided by the OS.

@primeos what are your thoughts?
