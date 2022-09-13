From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Tue, 13 Sep 2022 21:18:53 +0000
Message-ID: <190172.rc970091338@nixpkgs.nixlore.dev>
In-Reply-To: <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r970091338
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -0,0 +1,272 @@
> [...]
> +  cfg = config.my.services.freshrss;
> +
> +  poolName = "freshrss";
> +in
> +{
> +  meta.maintainers = with maintainers; [ etu stunkymonkey ];
> +
> +  options.my.services.freshrss = {

```suggestion
  options.services.freshrss = {
```
