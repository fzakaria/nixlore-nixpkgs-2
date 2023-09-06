From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 13:36:07 +0000
Message-ID: <253579.rc1317297944@nixpkgs.nixlore.dev>
In-Reply-To: <253579.r1613358469@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.r1613358469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317297944
X-GitHub-Login: TheBrainScrambler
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

version -> finalAttrs.version
