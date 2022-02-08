From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgraded vscode-extension-vadimcn-vscode-lldb to the latest version
Date: Tue, 08 Feb 2022 18:00:03 +0000
Message-ID: <158299.rc801914914@nixpkgs.nixlore.dev>
In-Reply-To: <158299.patch.621a8e23886b@nixpkgs.nixlore.dev>
References: <158299@nixpkgs.nixlore.dev> <158299.patch.621a8e23886b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158299#discussion_r801914914
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -98,7 +98,7 @@ in stdenv.mkDerivation {
>      description = "A native debugger extension for VSCode based on LLDB";
>      homepage = "https://github.com/vadimcn/vscode-lldb";
>      license = with licenses; [ mit ];
> -    maintainers = with maintainers; [ oxalica ];
> +    maintainers = with maintainers; [ nigelgbanks ];

Please add yourself as a maintainer

should be in `lib/maintainer-list.nix`

```
undefined variable 'nigelgbanks' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/misc/vscode-extensions/vscode-lldb/default.nix:101:39
```
