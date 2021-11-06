From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Sat, 06 Nov 2021 10:32:45 +0000
Message-ID: <144772.rc744109949@nixpkgs.nixlore.dev>
In-Reply-To: <144772.rc743948698@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.rc743948698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r744109949
X-GitHub-Login: Stunkymonkey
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

i am unable to find it, so yes good idea
