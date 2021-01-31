From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sun, 31 Jan 2021 05:12:30 +0000
Message-ID: <111299.rc567367215@nixpkgs.nixlore.dev>
In-Reply-To: <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567367215
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Web server scanner";
> +    license = licenses.gpl2Plus;
> +    homepage = "https://cirt.net/Nikto2";
> +    maintainers = with maintainers; [ shamilton ];
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
