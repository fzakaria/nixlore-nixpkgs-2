From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Sat, 20 Nov 2021 19:36:19 +0000
Message-ID: <146267.rc753706838@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r753706838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/online-judge-tools/default.nix b/pkgs/development/python-modules/online-judge-tools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ colorama online-judge-api-client requests ];
> +
> +  # Requires internet access
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "Tools for various online judges. Downloading sample cases, generating additional test cases, testing your code, and submitting it.";

```suggestion
    description = "Tools for various online judges. Download sample cases, generat additional test cases, test your code, and submit it.";
```
I am not sure what is proper English grammar but I think before it was a bit off.
