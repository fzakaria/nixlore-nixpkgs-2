From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init livekit and livekit-cli
Date: Sun, 06 Aug 2023 12:07:27 +0000
Message-ID: <193736.rc1285209291@nixpkgs.nixlore.dev>
In-Reply-To: <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
References: <193736@nixpkgs.nixlore.dev> <193736.patch.df2e3c13590c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193736#discussion_r1285209291
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/livekit/default.nix b/pkgs/servers/livekit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "livekit";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-O+nmPbh5msecYrMcXGzh+JmNXKjHt+M66yMYZ7LRDjc=";
> +  };
> +
> +  vendorSha256 = "sha256-V2svyh/QegO6/03cq8iWBxNMYtt+imFUrTwgLtB19uw=";

```suggestion
  vendorHash = "sha256-V2svyh/QegO6/03cq8iWBxNMYtt+imFUrTwgLtB19uw=";
```
