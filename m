From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-fprintd: init at 0.6
Date: Fri, 04 Feb 2022 20:54:33 +0000
Message-ID: <157807.rc799804225@nixpkgs.nixlore.dev>
In-Reply-To: <157807.rc799060215@nixpkgs.nixlore.dev>
References: <157807@nixpkgs.nixlore.dev> <157807.rc799060215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157807#discussion_r799804225
X-GitHub-Login: scottbot95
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

Issue created on open-fprintd: uunicorn/open-fprintd#14
