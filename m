From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 09:33:33 +0000
Message-ID: <124181.rc637816142@nixpkgs.nixlore.dev>
In-Reply-To: <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.patch.9e0ed182aa86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r637816142
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp -r inc/* $out/include/
> +    cp 66-mirics.rules $out/lib/udev/rules.d/
> +  '';
> +
> +  meta = with lib; {
> +    description = "SDRPlay API";
> +    homepage = "https://www.sdrplay.com/downloads/";
> +    license = licenses.unfree;

Is there a link to the license agreement/conditions that we could add here?
