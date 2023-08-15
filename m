From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gatekeeper: 3.12.0 -> 3.13.0
Date: Tue, 15 Aug 2023 10:11:39 +0000
Message-ID: <249129.rc1294419079@nixpkgs.nixlore.dev>
In-Reply-To: <249129.rc1294296298@nixpkgs.nixlore.dev>
References: <249129@nixpkgs.nixlore.dev> <249129.rc1294296298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249129#discussion_r1294419079
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/gatekeeper/default.nix b/pkgs/applications/networking/cluster/gatekeeper/default.nix
> @@ -2,17 +2,19 @@
>  , buildGoModule
>  , fetchFromGitHub
>  , installShellFiles
> +, gatekeeper
> +, testers

I'd originally planned to add passthru tests however had abandoned this idea and forgot to remove the `gatekeeper` and `testers` dependencies. 

fixed in: https://github.com/NixOS/nixpkgs/pull/249129/commits/229a5a31687fa48ef91d6ac67e2ef4faf7d5d9f9
