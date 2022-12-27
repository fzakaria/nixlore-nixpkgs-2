From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-tap: init at 3.3
Date: Tue, 27 Dec 2022 21:48:02 +0000
Message-ID: <207977.rc1057928988@nixpkgs.nixlore.dev>
In-Reply-To: <207977.patch.63a687ad75da@nixpkgs.nixlore.dev>
References: <207977@nixpkgs.nixlore.dev> <207977.patch.63a687ad75da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207977#discussion_r1057928988
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "5f0919a147cf0396b2f10d64d365a0bf8062e06543e93c675c9d37f5605e983c";
> +  };
> +
> +  propagatedBuildInputs = [ pytest tappy ];
> +
> +  meta = with lib; {
> +    description = "Test Anything Protocol (TAP) reporting plugin for pytest";
> +    homepage = "https://github.com/python-tap/pytest-tap";

```suggestion
    homepage = "https://github.com/python-tap/pytest-tap";
    changelog = "https://github.com/python-tap/pytest-tap/blob/v${version}/docs/releases.rst";
```
