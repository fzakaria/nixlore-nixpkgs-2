From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapBintoolsWith: fix dynamic linker path on NetBSD
Date: Tue, 01 Jun 2021 07:28:22 +0000
Message-ID: <124499.c851894083@nixpkgs.nixlore.dev>
In-Reply-To: <124499@nixpkgs.nixlore.dev>
References: <124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124499#issuecomment-851894083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looked odd to me at first, but I think overall it is clearer if we have an input for the package containing the dynamic linker and one for the one containing the libc, since they don't need to be in the same package as netbsd shows.
