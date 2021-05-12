From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Ansible 2.10
Date: Wed, 12 May 2021 11:55:12 +0000
Message-ID: <122670.rc630972376@nixpkgs.nixlore.dev>
In-Reply-To: <122670.patch.189ed4c10314@nixpkgs.nixlore.dev>
References: <122670@nixpkgs.nixlore.dev> <122670.patch.189ed4c10314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122670#discussion_r630972376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jxmlease/default.nix b/pkgs/development/python-modules/jxmlease/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python.interpreter} -m unittest discover -v
> +    runHook postCheck
> +  '';
> +
> +  meta = with lib; {
> +    description = "jxmlease converts between XML and intelligent Python data structures";

```suggestion
    description = "Converts between XML and intelligent Python data structures";
```
