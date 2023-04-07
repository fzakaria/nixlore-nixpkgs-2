From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Fri, 07 Apr 2023 13:22:23 +0000
Message-ID: <214063.rc1160698051@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1158967922@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1158967922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1160698051
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +        default = "https://www.anuko.com/time-tracker/user-guide/index.htm";
> +      };
> +
> +      email = {
> +        sender = lib.mkOption {
> +          type = lib.types.str;
> +          description = lib.mdDoc "Default sender for mail.";
> +          default = "Anuko Time Tracker <no-reply@timetracker.anuko.com>";

Yeah, you're right, but same as above, these are [the upstream project's defaults](https://www.anuko.com/time-tracker/install-guide/mail.htm). Maybe I should revise this.
