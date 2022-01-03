From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Mon, 03 Jan 2022 16:19:23 +0000
Message-ID: <153255.rc777573379@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#discussion_r777573379
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/fake-background-webcam/default.nix b/pkgs/applications/video/fake-background-webcam/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pyfakewebcam
> +    configargparse
> +    cmapy
> +  ];
> +  postPatch = ''
> +    cp ${./setup.py} setup.py
> +  '';
> +}

please add meta
