From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostwriter: 1.0.1 -> 2.0.0-rc3, build with newest libsForQt5
Date: Wed, 06 Jan 2021 00:21:58 +0000
Message-ID: <108474.rc552283926@nixpkgs.nixlore.dev>
In-Reply-To: <108474.patch.5d815cce8abc@nixpkgs.nixlore.dev>
References: <108474@nixpkgs.nixlore.dev> <108474.patch.5d815cce8abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108474#discussion_r552283926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ghostwriter/default.nix b/pkgs/applications/editors/ghostwriter/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.0.0-rc3";
>  
>    src = fetchFromGitHub {
>      owner = "wereturtle";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0jc6szfh5sdnafhwsr1xv7cn1fznniq58bix41hb9wlbkvq7wzi6";
> +    rev = "${version}";

```suggestion
    rev = version;
```
