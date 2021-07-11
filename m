From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-qr: init at 0.1.0
Date: Sun, 11 Jul 2021 14:56:54 +0000
Message-ID: <129908.rc667493840@nixpkgs.nixlore.dev>
In-Reply-To: <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
References: <129908@nixpkgs.nixlore.dev> <129908.patch.85f3a06c9f13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129908#discussion_r667493840
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quill-qr/default.nix b/pkgs/tools/security/quill-qr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  meta = {
> +    description = "Print QR codes for use with https://p5deo-6aaaa-aaaab-aaaxq-cai.raw.ic0.app/ (https://github.com/ninegua/ic-qr-scanner) ";
> +    homepage = "https://github.com/IvanMalison/quill-qr";
> +    maintainers = with lib.maintainers; [ imalison ];
> +    platforms = with lib.platforms; linux;
> +  };
> +}

```suggestion
  meta = with lib; {
    description = "Print QR codes for use with https://p5deo-6aaaa-aaaab-aaaxq-cai.raw.ic0.app/ (https://github.com/ninegua/ic-qr-scanner) ";
    homepage = "https://github.com/IvanMalison/quill-qr";
    maintainers = with maintainers; [ imalison ];
    platforms = with platforms; linux;
  };
}
```
