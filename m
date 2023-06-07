From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr service: allow setting user and group
Date: Wed, 07 Jun 2023 16:03:07 +0000
Message-ID: <236428.r1468074587@nixpkgs.nixlore.dev>
In-Reply-To: <236428@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428#pullrequestreview-1468074587
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change your commit message and the title of your PR to `nixos/prowlarr: allow setting user and group`.

> I was getting permission errors due to the dynamic user missing a home directory which was causing issues interfacing with Sonarr/Radarr and the like

Could you elaborate the issue?

In general, we should avoid static users/groups and use `DynamicUser` if possible.  See [this discussion](https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458) for more info.  [This](https://github.com/NixOS/nixpkgs/pull/195273#issuecomment-1377565056) may also be related.

I do not use this module, just some general comments.
