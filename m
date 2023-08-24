From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retool: init at unstable-2023-08-24
Date: Thu, 24 Aug 2023 13:27:07 +0000
Message-ID: <251042.rc1304324196@nixpkgs.nixlore.dev>
In-Reply-To: <251042.rc1304173200@nixpkgs.nixlore.dev>
References: <251042@nixpkgs.nixlore.dev> <251042.rc1304173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251042#discussion_r1304324196
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/retool/default.nix b/pkgs/applications/misc/retool/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "retool";
> +    rev =  "d8acdb960d35b5a6b01d7dc66b7e40b3ec451301";
> +    hash = "sha256-6y/7RR7O2xYKXdxaFtkRfnSlwygp/LRDUozUJo6ue7s=";
> +  };
> +
> +  patches = [
> +    # pythonRelaxDepsHook will not work in this package until
> +    # https://github.com/NixOS/nixpkgs/pull/248516 hits master

I will merge it because I will be in vacations for 2 weeks. Once I got back I can fix this.
