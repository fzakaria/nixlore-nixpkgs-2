From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trf: init at 4.09.1
Date: Sun, 19 Mar 2023 12:17:16 +0000
Message-ID: <221969.rc1141346421@nixpkgs.nixlore.dev>
In-Reply-To: <221969.patch.21affa5ff131@nixpkgs.nixlore.dev>
References: <221969@nixpkgs.nixlore.dev> <221969.patch.21affa5ff131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221969#discussion_r1141346421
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

```suggestion
    license = licenses.agpl3Plus;
```
