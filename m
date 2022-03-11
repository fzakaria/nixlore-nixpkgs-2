From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Fri, 11 Mar 2022 18:54:43 +0000
Message-ID: <163568.rc824989243@nixpkgs.nixlore.dev>
In-Reply-To: <163568.rc824708266@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.rc824708266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r824989243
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

I am not sure if we want to do that. @jonringer do you have an opinion on that?

Otherwise I would just do it for the packages right now.
