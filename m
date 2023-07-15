From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug option for GVfs
Date: Sat, 15 Jul 2023 11:09:47 +0000
Message-ID: <242278.c1636737401@nixpkgs.nixlore.dev>
In-Reply-To: <242278@nixpkgs.nixlore.dev>
References: <242278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242278#issuecomment-1636737401
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `systemd.user.services.gvfs-daemon.environment`. I do not see much of a point of a specialised option.

yes, that works fine.

it would be good to document it, but i don't know what would be the best place. maybe a gvfs page in the wiki, or a general section in nixos docs how to set environment variables with a similar example

any opinion?
