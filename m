From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: Add noisetorch to systemPackages with programs.noisetorch enable
Date: Wed, 03 Aug 2022 21:10:35 +0000
Message-ID: <184027.c1204486940@nixpkgs.nixlore.dev>
In-Reply-To: <184027@nixpkgs.nixlore.dev>
References: <184027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184027#issuecomment-1204486940
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry I'm curious if this is right. The usage of `security.wrappers.noisetorch` adds the wrapper `noisetorch` to the environment and this one should be launched. Adding it also to systemPackages adds an other conflicting noisetorch binary to the path.
Wouldn't it be better to avoid this duplicate entry and maybe add the .desktop file entry differently?
