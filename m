From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 22 Oct 2021 11:12:18 +0000
Message-ID: <141477.rc734448398@nixpkgs.nixlore.dev>
In-Reply-To: <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r734448398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh b/pkgs/servers/monitoring/prometheus/webui/update-web-deps.sh
> @@ -0,0 +1,33 @@
> [...]
> +
> +    mkdir -p $OUTPUT_PATH
> +    mv default.nix node-packages.nix package.json package-lock.json $OUTPUT_PATH
> +}
> +
> +update $1 "web/ui/module/codemirror-promql" "codemirror-promql" ../../../../../development/node-packages/node-env.nix
> +update $1 "web/ui/react-app" "webui" ../../../../../development/node-packages/node-env.nix
> +

```suggestion
```
