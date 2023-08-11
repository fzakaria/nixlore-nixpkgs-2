From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Fri, 11 Aug 2023 09:04:05 +0000
Message-ID: <246568.rc1291089043@nixpkgs.nixlore.dev>
In-Reply-To: <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.patch.188e5aea141b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1291089043
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix b/pkgs/tools/misc/SP800-90B_EntropyAssessment/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp ea_* $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/usnistgov/SP800-90B_EntropyAssessment";
> +    description = "Implementation of min-entropy assessment methods included in Special Publication 800-90B.";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ orichter thillux ];

Just saw that this was missing a license: it should probably have `lib.licenses.free` with a comment that states that it's the NIST software license.
