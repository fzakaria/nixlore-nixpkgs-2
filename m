From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea module creates system user and group without reproducible UID/GID
Date: Sun, 07 Nov 2021 23:46:02 +0000
Message-ID: <145014.c962704473@nixpkgs.nixlore.dev>
In-Reply-To: <145014@nixpkgs.nixlore.dev>
References: <145014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145014#issuecomment-962704473
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have assumed that every user/group that is created by an official module that resides in nixpkgs has a reproducible UID/GID configured. That would help in several occasions like data synchronization via a shard NFS for example. Using fixed UIDs/GIDs whereever possible would help in getting a really consistent system across different reinstalls.
