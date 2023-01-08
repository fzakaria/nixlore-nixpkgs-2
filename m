From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lukesmithxyz-bible-kjv: init at unstable-2022-06-01
Date: Sun, 08 Jan 2023 23:34:30 +0000
Message-ID: <209738.rc1064220948@nixpkgs.nixlore.dev>
In-Reply-To: <209738.patch.e11520382ebe@nixpkgs.nixlore.dev>
References: <209738@nixpkgs.nixlore.dev> <209738.patch.e11520382ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209738#discussion_r1064220948
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix b/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lukesmithxyz";
> +    repo = "kjv";
> +    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
> +    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
> +  };
> +
> +  buildInputs = with pkgs; [ gawk ];

```suggestion
  buildInputs = [ gawk ];
```
