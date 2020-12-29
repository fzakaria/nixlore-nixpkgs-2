From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wordcloud: 1.6.0 -> 1.8.1
Date: Tue, 29 Dec 2020 21:53:00 +0000
Message-ID: <107906.rc549862195@nixpkgs.nixlore.dev>
In-Reply-To: <107906.patch.5d84589c3d74@nixpkgs.nixlore.dev>
References: <107906@nixpkgs.nixlore.dev> <107906.patch.5d84589c3d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107906#discussion_r549862195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
> @@ -3,30 +3,38 @@
> [...]
> +
> +  disabledTests = [
> +    "test_cli_writes_to_stdout"
> +    "cli_as_executable"
> +  ];
> +
> +  doCheck = false;
> +  doInstallCheck = true;

```suggestion
```
