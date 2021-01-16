From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton-eda: init at 1.9.13-20201211
Date: Sat, 16 Jan 2021 17:48:48 +0000
Message-ID: <109552.rc558981115@nixpkgs.nixlore.dev>
In-Reply-To: <109552.patch.629e1d384dc3@nixpkgs.nixlore.dev>
References: <109552@nixpkgs.nixlore.dev> <109552.patch.629e1d384dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109552#discussion_r558981115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/lepton-eda/default.nix b/pkgs/applications/science/electronics/lepton-eda/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/lepton-eda";
> +    description = "Lepton Electronic Design Automation";
> +    longDescription = ''
> +      Lepton EDA is a suite of free software tools for designing electronics.
> +      It provides schematic capture, netlisting into over 30 netlist formats, and many other features.
> +    '';
> +    license = licenses.gpl2;

gpl2Plus or gpl2Only?
