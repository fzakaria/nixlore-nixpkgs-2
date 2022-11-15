From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moar: init at 1.10.0
Date: Tue, 15 Nov 2022 15:47:50 +0000
Message-ID: <201280.rc1022961727@nixpkgs.nixlore.dev>
In-Reply-To: <201280.rc1022915196@nixpkgs.nixlore.dev>
References: <201280@nixpkgs.nixlore.dev> <201280.rc1022915196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201280#discussion_r1022961727
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moar/default.nix b/pkgs/tools/misc/moar/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postInstall = ''
> +    installManPage ./moar.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Nice-to-use pager for humans";
> +    homepage = "https://github.com/walles/moar";
> +    license = licenses.bsd2; # More specifically, BSD2 with views sentence.

Sure thing! Does it have to be in a different PR or this PR is enough?
