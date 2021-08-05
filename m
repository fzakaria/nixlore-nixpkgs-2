From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton-eda: init at 1.9.13-20201211
Date: Thu, 05 Aug 2021 11:41:06 +0000
Message-ID: <109552.rc683374967@nixpkgs.nixlore.dev>
In-Reply-To: <109552.rc558981115@nixpkgs.nixlore.dev>
References: <109552@nixpkgs.nixlore.dev> <109552.rc558981115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109552#discussion_r683374967
X-GitHub-Login: tesq0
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

updated to gpl2Plus
