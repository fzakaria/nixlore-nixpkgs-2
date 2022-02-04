From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-fprintd: init at 0.6
Date: Fri, 04 Feb 2022 20:10:16 +0000
Message-ID: <157807.rc799779677@nixpkgs.nixlore.dev>
In-Reply-To: <157807.rc799060215@nixpkgs.nixlore.dev>
References: <157807@nixpkgs.nixlore.dev> <157807.rc799060215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157807#discussion_r799779677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/open-fprintd/default.nix b/pkgs/tools/security/open-fprintd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    wrapPythonProgramsIn "$out/lib/open-fprintd" "$out $pythonPath"
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Fprintd replacement which allows you to have your own backend as a standalone service";
> +    homepage = "https://github.com/uunicorn/open-fprintd";
> +    license = licenses.gpl2;

Opening issue about it in the package repo would probably be best way to find out.

I have seen that semi-often, we should probably consider updating the contributing docs. Or maybe introduce something like https://github.com/jtojnar/nixpkgs-hammering into CI pipeline, which checks for this.
