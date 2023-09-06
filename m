From: "softinio" <softinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Wed, 06 Sep 2023 22:35:22 +0000
Message-ID: <229201.rc1317899020@nixpkgs.nixlore.dev>
In-Reply-To: <229201.rc1317892613@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev> <229201.rc1317892613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#discussion_r1317899020
X-GitHub-Login: softinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -245,9 +245,11 @@ in {
>              ${lib.optionalString (cfg.mail.smtp.passwordFile != null)
>                ''export SMTP_USER_PWD="$(< $CREDENTIALS_DIRECTORY/SMTP_USER_PWD )"''}
> 
> +            printenv

@kirillrdy good catch ! Yes it was for debugging forgot to remove it in my haste. Corrected and removed now.
