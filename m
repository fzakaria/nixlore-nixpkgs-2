From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3_regc: init at 3.10.11
Date: Mon, 18 Nov 2024 13:29:13 +0000
Message-ID: <239436.rc1846585718@nixpkgs.nixlore.dev>
In-Reply-To: <239436.patch.67a002915d04@nixpkgs.nixlore.dev>
References: <239436@nixpkgs.nixlore.dev> <239436.patch.67a002915d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239436#discussion_r1846585718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/regcpython/3-10.nix b/pkgs/development/interpreters/python/regcpython/3-10.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "zq1997";
> +    repo = "RegCPython";
> +    rev = "a589237a3e306ab9c6c9a24e2971e850f7ebacb6";
> +    sha256 = "sha256-baHSTh0JRuAiG0HORk0NlCDmIB4njW00tPNOF0lXu60=";
> +  };
> +  version = "3.10.11_regc";
> +  meta = {
> +    description = "A register-based version of CPython";

```suggestion
    description = "Register-based version of CPython";
```
