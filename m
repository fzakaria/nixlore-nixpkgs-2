From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kappanhang: correct deps
Date: Tue, 15 Feb 2022 13:49:06 +0000
Message-ID: <160172.rc806849183@nixpkgs.nixlore.dev>
In-Reply-To: <160172.patch.80a483e8d825@nixpkgs.nixlore.dev>
References: <160172@nixpkgs.nixlore.dev> <160172.patch.80a483e8d825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160172#discussion_r806849183
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/kappanhang/default.nix b/pkgs/applications/radio/kappanhang/default.nix
> @@ -21,5 +21,6 @@ buildGoModule rec {
>      description = "Remote control for Icom radio transceivers";
>      license = licenses.mit;
>      maintainers = with maintainers; [ mvs ];
> +    platforms = platforms.unix;

For buildGoModule, we no longer recommend setting this if the package work with the default value, see #153464.
```suggestion
```
