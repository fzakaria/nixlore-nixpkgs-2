From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 22:17:23 +0000
Message-ID: <253579.rc1317885462@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317297944@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317297944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317885462
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installCheckPhase = ''
> +    $out/bin/${pname} -h
> +  '';
> +
> +  meta = with lib; {
> +    description = "A zero-configuration fan daemon for ThinkPads";
> +    homepage = "https://github.com/cdown/zcfan";
> +    changelog = "https://github.com/cdown/zcfan/tags/${version}";

https://github.com/NixOS/nixpkgs/pull/253579/commits/c05c27ebbde2dbdb49c232b57f109f4755050999
