From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium: 0.22.2 -> 1.0
Date: Thu, 06 Oct 2022 13:45:43 +0000
Message-ID: <194031.rc989070618@nixpkgs.nixlore.dev>
In-Reply-To: <194031.patch.e5c2ffc28862@nixpkgs.nixlore.dev>
References: <194031@nixpkgs.nixlore.dev> <194031.patch.e5c2ffc28862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194031#discussion_r989070618
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/calcmysky/default.nix b/pkgs/applications/science/astronomy/calcmysky/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ glm eigen qtbase ];
> +
> +  doCheck = true;
> +
> +  meta = with lib;{
> +    description = "Simulator of light scattering by planetary atmospheres";
> +    homepage = "https://github.com/10110111/CalcMySky";
> +    license = licenses.gpl3Plus;

The license seems to be `licenses.gpl3Only` (at least I couldn't find any hint that would indicate "gplv3 or later" in the GitHub repository)
