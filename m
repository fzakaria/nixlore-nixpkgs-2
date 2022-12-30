From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 30 Dec 2022 21:05:42 +0000
Message-ID: <208376.rc1059519594@nixpkgs.nixlore.dev>
In-Reply-To: <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev> <208376.patch.f2c75f068dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#discussion_r1059519594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ava-labs";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Uim2Q3LvNEV0C5/gFdAiXKy2oKbhhc/ifRyz5BIh6zE=";
> +  };
> +
> +  # go mod vendor has a bug, see: golang/go#57529

```suggestion
  # go mod vendor has a bug, see: https://github.com/golang/go/issues/57529
```
