From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lomiri: init basic development stuff
Date: Mon, 19 Jun 2023 19:55:05 +0000
Message-ID: <236282.rc1234426454@nixpkgs.nixlore.dev>
In-Reply-To: <236282.rc1234139583@nixpkgs.nixlore.dev>
References: <236282@nixpkgs.nixlore.dev> <236282.rc1234139583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236282#discussion_r1234426454
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dbus-test-runner/default.nix b/pkgs/development/tools/dbus-test-runner/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
> +  meta = with lib; {
> +    description = "A small little utility to run a couple of executables under a new DBus session for testing";
> +    homepage = "https://launchpad.net/dbus-test-runner";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.all;

Sure, everything that uses D-Bus has been marked `unix` now.
