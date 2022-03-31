From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Thu, 31 Mar 2022 14:44:56 +0000
Message-ID: <166575.c1084683333@nixpkgs.nixlore.dev>
In-Reply-To: <166575@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#issuecomment-1084683333
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure it's a good idea to split quota and fileSystems like that. might be better to add a quota submodule to the fileSystems member type? there's also `programs.xfs_quota` that may need some looking at and maybe integrating into a more comprehensive quota system.
