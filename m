From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-pdf(-to-pdf): init
Date: Mon, 08 Aug 2022 17:21:24 +0000
Message-ID: <182360.rc940482529@nixpkgs.nixlore.dev>
In-Reply-To: <182360.rc939669120@nixpkgs.nixlore.dev>
References: <182360@nixpkgs.nixlore.dev> <182360.rc939669120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182360#discussion_r940482529
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
> @@ -0,0 +1,205 @@
> [...]
> +    };
> +    options.Anonuser = mkOption {
> +      type = nullOr singleLineStr;
> +      default = "";
> +      example = "root";
> +      description = ''
> +        User for anonymous PDF creation.
> +        An empty value disables this feature.

(Github is hiding this suggestion and most of the suggestions below when I'm not logged in, so I haven't seen this and haven't fixed them yet.  I'm preparing another update, but it might take some time.)
