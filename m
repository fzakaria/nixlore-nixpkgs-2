From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update 21.03 to 21.05
Date: Tue, 12 Jan 2021 20:57:39 +0000
Message-ID: <108899.c758979222@nixpkgs.nixlore.dev>
In-Reply-To: <108899@nixpkgs.nixlore.dev>
References: <108899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108899#issuecomment-758979222
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2 more occurrences of 21.03 I found:
> 
> * https://github.com/lukegb/nixpkgs/blob/6340c4bf8ca5033b0723f14b52be0c5b69ecbd63/nixos/modules/services/web-apps/nextcloud.nix#L366
> * https://github.com/lukegb/nixpkgs/blob/6340c4bf8ca5033b0723f14b52be0c5b69ecbd63/nixos/modules/services/web-apps/hedgedoc.nix#L8

Those are intentionally as is: they're comparing stateVersion, so to avoid breaking existing configs (generated with stateVersion = "21.03") they should remain as is, I think.
