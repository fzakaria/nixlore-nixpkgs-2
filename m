From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botamusique: init at unstable-2021-01-02
Date: Sat, 13 Feb 2021 07:05:52 +0000
Message-ID: <112972.rc575632193@nixpkgs.nixlore.dev>
In-Reply-To: <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
References: <112972@nixpkgs.nixlore.dev> <112972.patch.8c77085b183b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112972#discussion_r575632193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
> @@ -1,31 +1,48 @@
> [...]
> +  checkInputs = [ pytest pycrypto ];
> +
>    pythonImportsCheck = [ "pymumble_py3" ];
>  
>    meta = with lib; {
>      description = "Python 3 version of pymumble, Mumble library used for multiple uses like making mumble bot.";
>      homepage = "https://github.com/azlux/pymumble";
>      license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
