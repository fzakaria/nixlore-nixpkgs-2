From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Thu, 13 Jul 2023 06:17:13 +0000
Message-ID: <242442.rc1262042642@nixpkgs.nixlore.dev>
In-Reply-To: <242442.rc1261585777@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.rc1261585777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1262042642
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A server based on Deno runtime, capable of running JavaScript, TypeScript, and WASM services";
> +    homepage = "https://github.com/supabase/edge-runtime";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ happysalada ];
> +    platforms = with platforms; all;

sounds good, thanks!
