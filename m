From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 13:23:24 +0000
Message-ID: <163568.rc824708266@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824708266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir "$out/share"
> +    cp "${checkpoint}" "$out/share/checkpoint.pth"
> +  '';
> +
> +  # Project has no tests
> +  doCheck = false;

Missing pythonImportsCheck.
