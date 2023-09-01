From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tango-controls: init at 9.4.2
Date: Fri, 01 Sep 2023 02:35:14 +0000
Message-ID: <247936.rc1312471010@nixpkgs.nixlore.dev>
In-Reply-To: <247936.patch.097f62ba0881@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev> <247936.patch.097f62ba0881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936#discussion_r1312471010
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open Source solution for SCADA and DCS";
> +    longDescription = ''
> +      Tango Controls is a toolkit for connecting hardware and software together. It is a mature software which is used by tens of sites to run highly complicated accelerator complexes and experiments 24 hours a day. It is free and Open Source. It is ideal for small and large installations. It provides full support for 3 programming languages - C++, Python and Java.
> +    '';
> +    homepage = "https://www.tango-controls.org";
> +    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/main/RELEASE_NOTES.md";

```suggestion
    changelog = "https://gitlab.com/tango-controls/cppTango/-/blob/${version}/RELEASE_NOTES.md";
```
