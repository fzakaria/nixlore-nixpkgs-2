From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinkle: 1.10.2 -> unstable-2021-02-06
Date: Tue, 30 Nov 2021 17:22:20 +0000
Message-ID: <146840.rc759501501@nixpkgs.nixlore.dev>
In-Reply-To: <146840.patch.195f13535760@nixpkgs.nixlore.dev>
References: <146840@nixpkgs.nixlore.dev> <146840.patch.195f13535760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146840#discussion_r759501501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -15,20 +15,20 @@
> [...]
> -    repo = pname;
>      owner = "LubosD";
> -    rev = "v${version}";
> -    sha256 = "0s0gi03xwvzp02ah4q6j33r9jx9nbayr6dxlg2ck9pwbay1nq1hx";
> +    repo = "twinkle";
> +    rev = "2301b66a3f54b266675415d261985488d86e9e4c";
> +    sha256 = "xSwcaj1Hm62iL7C/AxqjVR07VEae8gDgYdr2EWmCoOM=";
> +    fetchSubmodules = false;

```suggestion
```
that is the default. Not required to repeat it.
