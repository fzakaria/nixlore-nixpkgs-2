From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Sun, 07 Nov 2021 04:36:08 +0000
Message-ID: <144772.rc744201259@nixpkgs.nixlore.dev>
In-Reply-To: <144772.rc743948698@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.rc743948698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r744201259
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  extraInstallCommands = ''
> +    find ${src}
> +    echo "###"
> +    find $out
> +    mkdir -p $out/share/applications
> +    # cp ${src}/share/applications/arduino.desktop $out/share/applications/arduino.desktop

I don't have a Linux setup to test this right now. I think that as long as it works for you, and the diff looks good we just merge this PR.
