From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Mon, 07 Nov 2022 23:59:21 +0000
Message-ID: <98933.rc1016013661@nixpkgs.nixlore.dev>
In-Reply-To: <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r1016013661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/smtp-to-telegram/default.nix b/pkgs/servers/mail/smtp-to-telegram/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "smtp-to-telegram";
> +  version = "unstable-2020-05-09";
> +  rev = "8092fc365b902d160d3e3de6ceb7ca67a17392d0";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "KostyaEsmukov";
> +    repo = "smtp_to_telegram";

```suggestion

  src = fetchFromGitHub {
    owner = "KostyaEsmukov";
    repo = "smtp_to_telegram";
    rev = "8092fc365b902d160d3e3de6ceb7ca67a17392d0";
```
