From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace Squeak VM with OpenSmalltalk VM
Date: Fri, 26 Nov 2021 11:23:35 +0000
Message-ID: <147478.rc757425167@nixpkgs.nixlore.dev>
In-Reply-To: <147478.patch.2dd1d8de4a06@nixpkgs.nixlore.dev>
References: <147478@nixpkgs.nixlore.dev> <147478.patch.2dd1d8de4a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147478#discussion_r757425167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix b/pkgs/development/compilers/opensmalltalk-vm-squeak/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +          libuuid
> +        ])
> +      }
> +  '';
> +
> +  meta = with lib; {
> +    description = "OpenSmalltalk virtual machine for Squeak";
> +    homepage = "http://opensmalltalk.org/";

```suggestion
    homepage = "https://opensmalltalk.org/";
```
