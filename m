From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox_decrypt: init at unstable-2021-12-29
Date: Sat, 15 Jan 2022 18:53:44 +0000
Message-ID: <154637.rc785341809@nixpkgs.nixlore.dev>
In-Reply-To: <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
References: <154637@nixpkgs.nixlore.dev> <154637.patch.c0da379c1c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154637#discussion_r785341809
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/firefox_decrypt/default.nix b/pkgs/tools/security/firefox_decrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/unode/firefox_decrypt";
> +    description = "A tool to extract passwords from profiles of Mozilla Firefox and derivates.";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
