From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Mon, 13 Sep 2021 23:37:43 +0000
Message-ID: <137186.rc707790865@nixpkgs.nixlore.dev>
In-Reply-To: <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r707790865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,82 @@
> [...]
> +  };
> +
> +  pname = "lemmy-ui";
> +  version = "0.12.2";
> +  src = fetchFromGitHub {
> +    owner = "LemmyNet";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
