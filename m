From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Thu, 15 Jul 2021 19:32:40 +0000
Message-ID: <130196.rc670750857@nixpkgs.nixlore.dev>
In-Reply-To: <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev> <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#discussion_r670750857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdaps-gl/default.nix b/pkgs/tools/misc/hdaps-gl/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -      pname = "hdaps-gl";
> -      inherit version;
> -      src = fetchFromGitHub {
> -            owner = "linux-thinkpad";
> -            repo = "hdaps-gl";
> -            rev = version;
> -            sha256 = "0jywsrcr1wzkjig5cvz014c3r026sbwscbkv7zh1014lkjm0kyyh";
> -      };

```suggestion
```
