From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Fri, 27 Nov 2020 01:50:40 +0000
Message-ID: <101019.rc531326087@nixpkgs.nixlore.dev>
In-Reply-To: <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r531326087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Share linux event devices with other machines";
> +    homepage = "https://github.com/Blub/netevent";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.rgrunbla ];

```suggestion
    maintainers = with maintainers; [ rgrunbla ];
```
