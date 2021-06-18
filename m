From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vazir-code-font: init at 1.1.2
Date: Fri, 18 Jun 2021 11:41:05 +0000
Message-ID: <127276.rc654362402@nixpkgs.nixlore.dev>
In-Reply-To: <127276.patch.8e22d687292f@nixpkgs.nixlore.dev>
References: <127276@nixpkgs.nixlore.dev> <127276.patch.8e22d687292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127276#discussion_r654362402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vazir-code-font/default.nix b/pkgs/data/fonts/vazir-code-font/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    find . -name '*.ttf' -exec install -m444 -Dt $out/share/fonts/truetype {} \;
> +  '';
> +  sha256 = "0ivwpn9xm2zwhwgg9mghyiy5v66cn4786w9j6rkff5cmzshv279r";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rastikerdar/vazir-code-font";
> +    description =
> +      "A Persian (farsi) Monospaced Font for coding - فونت (قلم) فارسی وزیرکد برای کد نویسی ";

```suggestion
    description = "A Persian (farsi) Monospaced Font for coding";
```
If the arabian part is important for you please move it into longDescription.
