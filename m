From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cryptpad: allow config with attrset
Date: Fri, 12 Jun 2020 18:13:38 +0000
Message-ID: <89384.rc439572708@nixpkgs.nixlore.dev>
In-Reply-To: <89384.rc436359577@nixpkgs.nixlore.dev>
References: <89384@nixpkgs.nixlore.dev> <89384.rc436359577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89384#discussion_r439572708
X-GitHub-Login: eadwu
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

Should be fixed now.
