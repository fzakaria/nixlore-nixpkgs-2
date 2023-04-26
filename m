From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinc-client: init at 18.2.7
Date: Wed, 26 Apr 2023 18:29:17 +0000
Message-ID: <226898.rc1178249923@nixpkgs.nixlore.dev>
In-Reply-To: <226898.patch.e0ea2b3e0a93@nixpkgs.nixlore.dev>
References: <226898@nixpkgs.nixlore.dev> <226898.patch.e0ea2b3e0a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226898#discussion_r1178249923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cinc-client/default.nix b/pkgs/tools/misc/cinc-client/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  passthru.updateScript = bundlerUpdateScript "chef-bin";
> +
> +  meta = with lib; {
> +    description = "Cinc Client is the community build of the Chef infra client";
> +    homepage = "https://cinc.sh/start/client/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ dylanmtaylor ];
> +    platforms = platforms.unix;

```suggestion
```
