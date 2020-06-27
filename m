From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Sat, 27 Jun 2020 14:32:03 +0000
Message-ID: <91647.rc446532432@nixpkgs.nixlore.dev>
In-Reply-To: <91647.patch.313959727797@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.patch.313959727797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r446532432
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "whisper";
> +  version = "2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "refresh-bio";
> +    repo = "Whisper";
> +    rev = "v2.0";

```suggestion
    rev = "v${version}";
```

https://nixos.wiki/wiki/Nix_Expression_Language#rec_statement
