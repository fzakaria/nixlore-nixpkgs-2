From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Thu, 20 Jul 2023 17:06:14 +0000
Message-ID: <234318.rc1269742142@nixpkgs.nixlore.dev>
In-Reply-To: <234318.rc1263026398@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.rc1263026398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1269742142
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,6 +1,18 @@
> [...]
> +, withColoredStdoutReporter ? false
> +, withXMPPReporter ? false
> +
> +, withOCRFilter ? false
> +, withPdf2textFilter ? false
> +, withHtml2textFilter ? false
> +, withBeautifyFilter ? false
> +, withJqFilter ? false

> Maybe we make a small and a full variant

Like polybar and polybarFull? I think this is a good idea, but what features should be included in a small variant? imho a small version can be without all these features, or only with jq.
