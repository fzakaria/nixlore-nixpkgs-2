From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-bridge: 2020-11-10 -> 2021-04-25
Date: Fri, 07 May 2021 14:31:59 +0000
Message-ID: <122022.rc628257291@nixpkgs.nixlore.dev>
In-Reply-To: <122022.patch.765b9672e159@nixpkgs.nixlore.dev>
References: <122022@nixpkgs.nixlore.dev> <122022.patch.765b9672e159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122022#discussion_r628257291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "RSS-Bridge";
>      repo = "rss-bridge";
>      rev = version;
> -    sha256 = "00cp61lqvhi7b7j0rglsqg3l7cg8s9b8vq098bgvg5dygyi44hyv";
> +    sha256 = "0dkw8xq710q0wclyr003357gk0vgb5pmpcx75k13pv56c3mrg9vm";
>    };
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
