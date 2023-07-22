From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/gitea: set service type to `notify`"
Date: Sat, 22 Jul 2023 16:47:59 +0000
Message-ID: <244843.c1646627886@nixpkgs.nixlore.dev>
In-Reply-To: <244843@nixpkgs.nixlore.dev>
References: <244843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244843#issuecomment-1646627886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a premature merge from the views of Forgejo maintainers and a frustrating one because they are not put in reviewers list, they have to actively monitor any change and they don't necessarily proactively set code owners to get pinged.

Nothing was merged premature. The PR was open for 4 days and contained a security update. We had at least 4 people involved in the reviewing process.

Splitting the module will just duplicate code, as forgejo is just a soft fork which currently shares 99% of the options with gitea.
