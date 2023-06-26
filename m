From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multiple-outputs.sh: Install static libraries into `$static->$dev->$out`
Date: Mon, 26 Jun 2023 16:37:47 +0000
Message-ID: <229758.c1607837254@nixpkgs.nixlore.dev>
In-Reply-To: <229758@nixpkgs.nixlore.dev>
References: <229758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229758#issuecomment-1607837254
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Luabee -- the CUDA maintainer team sees this as a very useful feature for automatically splitting out static libraries from CUDA redistributable. A number of the redistributables we use include static and dynamic libraries and approach a gigabyte in size. Being able to split out static copies of the library would allow us to shave hundreds of megabytes!

What are your thoughts on the status of this PR? Do you see additional places for testing or improvement? I'd love to help if I can!
