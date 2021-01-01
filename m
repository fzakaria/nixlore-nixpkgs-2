From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Fri, 01 Jan 2021 23:33:28 +0000
Message-ID: <95797.rc550819893@nixpkgs.nixlore.dev>
In-Reply-To: <95797.rc550810847@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.rc550810847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r550819893
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      games. AHX was designed to create a very SID-like sound on the Amiga.
> +
> +      HivelyTracker can import and export modules and instruments in the AHX
> +      format, but it also improves on AHX in several ways and therefore has
> +      its own instrument and module formats.
> +    '';
> +    license = licenses.bsd3;
> +    platforms = platforms.all;

If `Makefile.linux` is really used to build macOS version too, I would add a comment, because I found this very confusing.
