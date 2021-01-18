From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CHOWTapeModel: init at unstable-2020-12-12
Date: Mon, 18 Jan 2021 19:40:32 +0000
Message-ID: <106746.rc559766199@nixpkgs.nixlore.dev>
In-Reply-To: <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
References: <106746@nixpkgs.nixlore.dev> <106746.patch.8777af68234e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106746#discussion_r559766199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/CHOWTapeModel/default.nix b/pkgs/applications/audio/CHOWTapeModel/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cp ${pname}  $out/bin
> +    cp ../../../../Manual/ChowTapeManual.pdf $out/share/doc/${pname}/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/jatinchowdhury18/AnalogTapeModel";
> +    description = "Physical modelling signal processing for analog tape recording. LV2, VST3 and standalone";
> +    license = with licenses; [ gpl3 ];

Plus or Only?
