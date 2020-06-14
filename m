From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Sun, 14 Jun 2020 12:33:25 +0000
Message-ID: <89384.rc439825230@nixpkgs.nixlore.dev>
In-Reply-To: <89384.rc436359577@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev> <89384.rc436359577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#discussion_r439825230
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -50,5 +76,23 @@ in
>          WorkingDirectory = "%S/cryptpad";
>        };
>      };
> +
> +    services.cryptpad.settings = {

I'll test this soon.
Is it really impossible to use the `default` key of mkOption ? This way the default value is shown on https://nixos.org/nixos/options.html.
