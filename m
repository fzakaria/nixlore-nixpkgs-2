From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Thu, 16 Dec 2021 08:43:50 +0000
Message-ID: <124556.c995559052@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-995559052
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thanks for this PR. But since it's time to change the way we handle wrappers, I created a new issue to mention another problem that can be problematic with wrappers (namely that `$0` points in scripts to the wrapping program instead of the original program, which causes troubles if `$0` is used to restart the program later), together with a proposed solution to solve it https://github.com/NixOS/nixpkgs/issues/150841.

Note that as it, this PR does not solve it (nor does https://github.com/NixOS/nixpkgs/pull/150079). Would be great if both issues could be solved at once.
