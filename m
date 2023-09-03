From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: update package, init module, add vm test
Date: Sun, 03 Sep 2023 23:39:00 +0000
Message-ID: <253022.rc1314334631@nixpkgs.nixlore.dev>
In-Reply-To: <253022.rc1314316769@nixpkgs.nixlore.dev>
References: <253022@nixpkgs.nixlore.dev> <253022.rc1314316769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253022#discussion_r1314334631
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -0,0 +1,104 @@
> [...]
> +        KillMode = "process";
> +        KillSignal = "SIGINT";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        StandardOutput = "syslog";
> +        StandardError = "syslog";
> +        SyslogIdentifier = "stalwart-mail";
> +

(Also, I do not see the necessity of `settings.server.run-as.user = "stalwart-mail"` in either case)?
