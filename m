From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Fri, 03 Jul 2020 09:00:30 +0000
Message-ID: <91647.rc449467050@nixpkgs.nixlore.dev>
In-Reply-To: <91647.patch.313959727797@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.patch.313959727797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r449467050
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "whisper";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "refresh-bio";
> +    repo = "Whisper";

Here you can also use 
```suggestion
    repo = pname;
```
