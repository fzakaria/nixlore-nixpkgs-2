From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: handle mkdir(2)
Date: Wed, 06 Oct 2021 22:02:06 +0000
Message-ID: <140784.c937227191@nixpkgs.nixlore.dev>
In-Reply-To: <140784@nixpkgs.nixlore.dev>
References: <140784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140784#issuecomment-937227191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, because it's a bugfix. Do you think it's risky?

Tests that are currently broken on 21.05 are likely disabled so they can't use this without being enabled again. Is libredirect used outside of the nix snadbox? I think libredirect is mostly used to redirect /etc/protocols and /etc/services.
