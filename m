From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update linux_latest, add release notes
Date: Sat, 29 May 2021 01:06:08 +0000
Message-ID: <122598.c850741726@nixpkgs.nixlore.dev>
In-Reply-To: <122598@nixpkgs.nixlore.dev>
References: <122598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122598#issuecomment-850741726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest should reference the latest available. If that causes issues for people that use a particular module, then they should pin it according to their needs as other have said.

Even as a zfs user myself, I don't like the idea of preferential treatment toward a particular module; this opens the door to prevent a bump to whoever thinks a module is "block worthy". In cases like these, people should use the default `linuxPackages` which tries to follow a more reasonable LTS release.

EDIT: english
