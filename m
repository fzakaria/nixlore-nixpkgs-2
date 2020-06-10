From: "fabianhauser" <fabianhauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 13:53:38 +0000
Message-ID: <90051.rc438139868@nixpkgs.nixlore.dev>
In-Reply-To: <90051.rc438123404@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.rc438123404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438139868
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster-time-tracker/default.nix b/pkgs/applications/misc/hamster-time-tracker/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    wrapPythonProgramsIn $out/libexec "$out $pythonPath"
> +    wrapGAppsHook
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Time Tracking Application";
> +    homepage = "http://projecthamster.org/";
> +    license = licenses.gpl3;

This seems to be a BSD 3-Clause license, which is compatible to the GPL [according to the FSF](https://www.gnu.org/licenses/license-list.html#ModifiedBSD).
