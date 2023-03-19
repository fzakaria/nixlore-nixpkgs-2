From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 2.0.0rc5 -> 2.0.0
Date: Sun, 19 Mar 2023 11:30:02 +0000
Message-ID: <221980.rc1141337278@nixpkgs.nixlore.dev>
In-Reply-To: <221980.patch.e0766668c2a9@nixpkgs.nixlore.dev>
References: <221980@nixpkgs.nixlore.dev> <221980.patch.e0766668c2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221980#discussion_r1141337278
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -2,29 +2,33 @@
> [...]
>    pname = "printrun";
> -  version = "2.0.0rc5";
> +  version = "2.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "kliment";
>      repo = "Printrun";
>      rev = "${pname}-${version}";

```suggestion
    rev = "printrun-${version}";
```
