From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mujmap: init at 0.1.1
Date: Thu, 12 May 2022 08:39:20 +0000
Message-ID: <172648.rc871106211@nixpkgs.nixlore.dev>
In-Reply-To: <172648.patch.c92adc1c16d5@nixpkgs.nixlore.dev>
References: <172648@nixpkgs.nixlore.dev> <172648.patch.c92adc1c16d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172648#discussion_r871106211
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mujmap/default.nix b/pkgs/applications/networking/mujmap/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [
> +    notmuch
> +  ] ++ lib.optional stdenv.isDarwin Security;
> +
> +  meta = with lib; {
> +    description = "Bridge for synchronizing email and tags between JMAP and notmuch";
> +    homepage = "https://github.com/elizagamedev/mujmap/";
> +    license = licenses.gpl3;

According to be [file header](https://github.com/elizagamedev/mujmap/blob/main/src/args.rs#L7), the license is GPLv3+.

```suggestion
    license = licenses.gpl3Plus;
```
