From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-hl7: init at 0.4.5
Date: Wed, 04 Oct 2023 15:32:59 +0000
Message-ID: <259013.rc1346080952@nixpkgs.nixlore.dev>
In-Reply-To: <259013.patch.7504dd4113a3@nixpkgs.nixlore.dev>
References: <259013@nixpkgs.nixlore.dev> <259013.patch.7504dd4113a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259013#discussion_r1346080952
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-hl7/default.nix b/pkgs/development/python-modules/python-hl7/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "hl7" ];
> +
> +  meta = with lib; {
> +    description = "A simple library for parsing messages of Health Level 7 (HL7) version 2.x into Python objects";
> +    homepage = "https://python-hl7.readthedocs.org";

```suggestion
    homepage = "https://python-hl7.readthedocs.org";
    changelog = "https://python-hl7.readthedocs.io/en/latest/changelog.html";
```
