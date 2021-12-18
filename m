From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: init as 4.0.1
Date: Sat, 18 Dec 2021 03:08:26 +0000
Message-ID: <151131.rc771774617@nixpkgs.nixlore.dev>
In-Reply-To: <151131.patch.e1b3d18cbc51@nixpkgs.nixlore.dev>
References: <151131@nixpkgs.nixlore.dev> <151131.patch.e1b3d18cbc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151131#discussion_r771774617
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A set of cli tools for the conventional commit and semver specifications.";
> +    homepage = "https://github.com/oknozor/cocogitto.git";

```suggestion
    homepage = "https://github.com/oknozor/cocogitto";
```
