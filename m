From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 15:36:38 +0000
Message-ID: <130062.rc669730066@nixpkgs.nixlore.dev>
In-Reply-To: <130062.patch.ea182cdb99b1@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev> <130062.patch.ea182cdb99b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#discussion_r669730066
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -107,6 +107,11 @@ in {
>          type = types.str;
>          description = ''
>            Public URL where plausible is available.
> +
> +          Note that <literal>/path</literal> components are currently ignored:
> +          <link xlink:href="https://github.com/plausible/analytics/issues/1182">
> +            https://github.com/plausible/analytics/issues/1182
> +          </link>.

`<xref xlink:href="..." />` should be sufficient here.
