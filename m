From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Fri, 03 Dec 2021 01:06:59 +0000
Message-ID: <148304.rc761578488@nixpkgs.nixlore.dev>
In-Reply-To: <148304.patch.4251a340e0c4@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev> <148304.patch.4251a340e0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#discussion_r761578488
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  preConfigure = ''
> +    sed 's,/bin/bash,${stdenv.shell},' -i src/Core/Runner.cpp
> +  '';
> +
> +  meta = with lib; {
> +    description = "An IDE specially designed for competitive programming";
> +    homepage = "https://cpeditor.org";
> +    license = licenses.gpl3Plus;

Missing `maintainers`.
