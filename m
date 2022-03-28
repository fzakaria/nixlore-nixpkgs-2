From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notifymuch: Init at 0.1
Date: Mon, 28 Mar 2022 14:56:47 +0000
Message-ID: <166075.rc836527216@nixpkgs.nixlore.dev>
In-Reply-To: <166075.patch.962bdf1a0f05@nixpkgs.nixlore.dev>
References: <166075@nixpkgs.nixlore.dev> <166075.patch.962bdf1a0f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166075#discussion_r836527216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifymuch/default.nix b/pkgs/development/python-modules/notifymuch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "notifymuch";
> +  version = "0.1";
> +  disabled = !isPy3k;
> +
> +  src = fetchFromGitHub {
> +    owner = "kspi";
> +    repo = "notifymuch";
> +    rev = "9d4aaf54599282ce80643b38195ff501120807f0";

```suggestion
    # https://github.com/kspi/notifymuch/issues/11
    rev = "9d4aaf54599282ce80643b38195ff501120807f0";
```
