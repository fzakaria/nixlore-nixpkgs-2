From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyjson5: remove duplicate package, python310Packages.json5: 0.9.6 -> 0.9.9
Date: Sun, 28 Aug 2022 13:56:13 +0000
Message-ID: <188601.rc956732830@nixpkgs.nixlore.dev>
In-Reply-To: <188601.patch.bdf2706f0941@nixpkgs.nixlore.dev>
References: <188601@nixpkgs.nixlore.dev> <188601.patch.bdf2706f0941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188601#discussion_r956732830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -126,6 +126,7 @@ mapAliases ({
>    pycryptodome-test-vectors = throw "pycryptodome-test-vectors has been removed because it is an internal package to pycryptodome"; # added 2022-05-28
>    pyialarmxr = pyialarmxr-homeassistant; # added 2022-06-07
>    pyialarmxr-homeassistant = throw "The package was removed together with the component support in home-assistant 2022.7.0"; # added 2022-07-07
> +  pyjson5 = throw "pyjson5 has been renamed to/replaced by json5"; # added 2022-08-28

```suggestion
  pyjson5 = json5; # added 2022-08-28
```
