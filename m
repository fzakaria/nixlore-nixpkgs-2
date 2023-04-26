From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inspec: init at 5.21.29
Date: Wed, 26 Apr 2023 18:31:49 +0000
Message-ID: <226933.rc1178252250@nixpkgs.nixlore.dev>
In-Reply-To: <226933.patch.e30c0604880a@nixpkgs.nixlore.dev>
References: <226933@nixpkgs.nixlore.dev> <226933.patch.e30c0604880a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226933#discussion_r1178252250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inspec/default.nix b/pkgs/tools/misc/inspec/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  exes = ["inspec"];
> +
> +  passthru.updateScript = bundlerUpdateScript "inspec";
> +
> +  meta = with lib; {
> +    description = "Inspec is an open-source testing framework for infrastructure with a human- and machine-readable language for specifying compliance, security and policy requirements";
> +    homepage = "http://inspec.io/";

```suggestion
    homepage = "https://inspec.io/";
```
