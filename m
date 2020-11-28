From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 19:00:14 +0000
Message-ID: <98234.rc532094530@nixpkgs.nixlore.dev>
In-Reply-To: <98234.rc532093535@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.rc532093535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532094530
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,432 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "n8n";
> +      description = "Group under which n8n runs.";
> +    };
> +
> +    config = {

So basically, I rename my "config" key to a single empty option, link to the documentation, and use a lib to build the json file?

Is there a general policy for the default?
