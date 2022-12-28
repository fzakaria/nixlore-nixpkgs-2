From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Wed, 28 Dec 2022 11:04:44 +0000
Message-ID: <205636.rc1058266130@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1057894327@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1057894327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1058266130
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,163 @@
> [...]
> +        default = "hooks";
> +        example = "protocol://yourserver:port/PREFIX/:hook-id";
> +        description = mdDoc ''
> +          The URL path prefix to use for served hooks.
> +        '';
> +      };
> +      hooks = mkOption {
> +        type = types.str;

This was modified in favor of a string in 3c65372ac93a61ba1a38c9920869f3d92b6aedf2 as per [this comment](https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051495119) in the current PR.

Thank you very much for the comments. I learned more about options and discovered that probably a few things could be automated e.g checking that `enable` and `package` are of certain option types. 
To be honest though, I'm kind of mentally done with this PR and am going to move on to other things I was planning on working on and learning during the holiday season. Reading nixos RFCs weren't on my list :wink:
