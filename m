From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Thu, 08 Jun 2023 17:29:53 +0000
Message-ID: <225877.rc1223352402@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1190479138@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1190479138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1223352402
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,6 +34,9 @@ Keep an old app running and swap the ports when the new one is booted.
>            host = "*4";
>            port = 6981;
>          }];
> +        # rotate-logs = false; emits keter logs and it's applications to stderr
> +        # which allows journald to capture them.
> +        rotate-logs = false;
>        };

I copied the pattern as you suggested.
This is much nicer in usage.
