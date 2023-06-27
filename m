From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Tue, 27 Jun 2023 07:27:20 +0000
Message-ID: <214063.rc1243261065@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1158967443@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1158967443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1243261065
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +          description = lib.mdDoc "MTA hostname.";
> +          default = "localhost";
> +        };
> +
> +        smtpPort = lib.mkOption {
> +          type = lib.types.int;
> +          description = lib.mdDoc "MTA port.";
> +          default = 465;

> ~I will stick to using the defaults that the upstream project provides. It's not critical for this PR to move forward, people are welcome to open an issue afterwards and I will address it as the package maintainer.~

On second thought, looking at the next suggestion about using the default email address I agree that we're better off not setting a default. Definitely not for the sender address and then to stay consistent with that vision also not for the smtp port number.
