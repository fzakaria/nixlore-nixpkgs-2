From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsq: 0.3.5 -> 1.2.1
Date: Thu, 21 Oct 2021 20:40:50 +0000
Message-ID: <142283.rc734030562@nixpkgs.nixlore.dev>
In-Reply-To: <142283.patch.f85782360cee@nixpkgs.nixlore.dev>
References: <142283@nixpkgs.nixlore.dev> <142283.patch.f85782360cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142283#discussion_r734030562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nsq/default.nix b/pkgs/servers/nsq/default.nix
> @@ -1,18 +1,26 @@
> [...]
> +  excludedPackages = [ "bench" ];
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    homepage = "https://nsq.io/";
> +    description = "A realtime distributed messaging platform";
> +    changelog = "https://github.com/nsqio/nsq/raw/v${version}/ChangeLog.md";

Missing maintainer.
