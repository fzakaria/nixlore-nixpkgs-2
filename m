From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-qr: init at 0.1.0
Date: Sun, 11 Jul 2021 16:51:26 +0000
Message-ID: <129908.rc667508066@nixpkgs.nixlore.dev>
In-Reply-To: <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
References: <129908@nixpkgs.nixlore.dev> <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129908#discussion_r667508066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill-qr/default.nix b/pkgs/tools/security/quill-qr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +
> +    wrapProgram $out/bin/quill-qr.sh --prefix PATH : "${wrapperPath}"
> +  '';
> +
> +  meta = {
> +    description = "Print QR codes for use with https://p5deo-6aaaa-aaaab-aaaxq-cai.raw.ic0.app/ (https://github.com/ninegua/ic-qr-scanner) ";

```suggestion
    description = "Print QR codes for use with https://p5deo-6aaaa-aaaab-aaaxq-cai.raw.ic0.app/";
```
