From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4acut: Init at 0.1.2
Date: Sun, 24 Jan 2021 11:11:55 +0000
Message-ID: <110660.rc563275851@nixpkgs.nixlore.dev>
In-Reply-To: <110660.patch.22075f6e11df@nixpkgs.nixlore.dev>
References: <110660@nixpkgs.nixlore.dev> <110660.patch.22075f6e11df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110660#discussion_r563275851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/m4acut/default.nix b/pkgs/applications/audio/m4acut/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ l-smash ];
> +
> +  meta = with lib; {
> +    description = "Losslessly & gaplessly cut m4a (AAC in MP4) files.";
> +    homepage = "https://github.com/nu774/m4acut";
> +    license = with licenes; [ bsdOriginal zlib ];

```suggestion
    license = with licenses; [ bsdOriginal zlib ];
```
