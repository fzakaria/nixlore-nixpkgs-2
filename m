From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soapyrtlsdr: 0.3.0 -> 0.3.3
Date: Mon, 25 Jul 2022 02:40:01 +0000
Message-ID: <182762.rc928368360@nixpkgs.nixlore.dev>
In-Reply-To: <182762.patch.c51440bf8bd7@nixpkgs.nixlore.dev>
References: <182762@nixpkgs.nixlore.dev> <182762.patch.c51440bf8bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182762#discussion_r928368360
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
> @@ -1,31 +1,37 @@
> [...]
>    cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
>  
>    meta = with lib; {
>      homepage = "https://github.com/pothosware/SoapyRTLSDR";
>      description = "SoapySDR plugin for RTL-SDR devices";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ragge ];
> +    maintainers = with maintainers; [ luizribeiro ragge ];

From what I've seen, it's more common to add new maintainers after the existing ones.

```suggestion
    maintainers = with maintainers; [ ragge luizribeiro ];
```
