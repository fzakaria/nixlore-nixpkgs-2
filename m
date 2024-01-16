From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: add mdevctl to path
Date: Tue, 16 Jan 2024 13:13:14 +0000
Message-ID: <258379.c1893719306@nixpkgs.nixlore.dev>
In-Reply-To: <258379@nixpkgs.nixlore.dev>
References: <258379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258379#issuecomment-1893719306
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked that this works at all? Because libvirt sometimes expects tools to be in $PATH rather than searching it at compile time and baking the path into the binary. What you are doing in this PR is not the same as setting `systemd.services.libvirtd.path`.

Also note our [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
