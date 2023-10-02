From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfft: init at 3.5.3
Date: Mon, 02 Oct 2023 19:07:39 +0000
Message-ID: <257443.rc1343056695@nixpkgs.nixlore.dev>
In-Reply-To: <257443.patch.63fec1a56913@nixpkgs.nixlore.dev>
References: <257443@nixpkgs.nixlore.dev> <257443.patch.63fec1a56913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257443#discussion_r1343056695
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfft/package.nix b/pkgs/by-name/nf/nfft/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = [ fftw ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Nonequispaced fast Fourier transform";
> +    homepage = "https://www-user.tu-chemnitz.de/~potts/nfft/";
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = lib.licenses.gpl2Plus;
```
https://github.com/NFFT/nfft#legal-information--credits
