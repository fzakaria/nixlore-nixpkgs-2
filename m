From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Wed, 01 Feb 2023 14:56:41 +0000
Message-ID: <163568.rc1093337860@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r1093337860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, mido
> +, torch
> +, torchlibrosa
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "piano-transcription-inference";
> +  version = "0.0.5";

```suggestion
  version = "0.0.5";
  format = "setuptools";
```

Went missing apparently.
