From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Mon, 24 Jan 2022 00:11:02 +0000
Message-ID: <146267.rc790352153@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r790352153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-api-client/default.nix b/pkgs/development/python-modules/online-judge-api-client/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    jsonschema
> +    lxml
> +    requests
> +    toml
> +  ];
> +
> +  # Requires internet access
> +  doCheck = false;

```suggestion
  doCheck = false;

  pythonImportsCheck = [ "onlinejudge" "onlinejudge_api" ];
```
