From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trf: init at 4.09.1
Date: Sun, 19 Mar 2023 12:38:45 +0000
Message-ID: <221969.rc1141351631@nixpkgs.nixlore.dev>
In-Reply-To: <221969.rc1141346421@nixpkgs.nixlore.dev>
References: <221969@nixpkgs.nixlore.dev> <221969.rc1141346421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221969#discussion_r1141351631
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trf/default.nix b/pkgs/applications/science/biology/trf/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-73LypVqBdlRdDCblf9JNZQmS5Za8xpId4ha5GjTJHDo=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Tandem Repeats Finder: a program to analyze DNA sequences";
> +    homepage = "https://tandem.bu.edu/trf/trf.html";
> +    license = licenses.agpl3;

That's from here https://github.com/Benson-Genomics-Lab/TRF/blob/355c1f92b24f6b2e71650eda3549d46f0316e571/src/trf.c#L7-L10: `version 3 of
the License, or (at your option) any later version`.
