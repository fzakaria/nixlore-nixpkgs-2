From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Fri, 01 Jan 2021 22:56:37 +0000
Message-ID: <95797.rc550816879@nixpkgs.nixlore.dev>
In-Reply-To: <95797.rc550810847@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.rc550810847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r550816879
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

Are you sure? Asking this because of this: https://github.com/NixOS/nixpkgs/pull/95797/files#diff-0cfddbf69581aafdc210af5518f6fcc7f15b0926db12a2b2ffe56cd2a9d49f2aR38
