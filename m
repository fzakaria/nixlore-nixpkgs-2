From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disfetch: init at 1.12
Date: Mon, 28 Dec 2020 16:28:42 +0000
Message-ID: <107811.rc549407039@nixpkgs.nixlore.dev>
In-Reply-To: <107811.patch.969356d3aeaf@nixpkgs.nixlore.dev>
References: <107811@nixpkgs.nixlore.dev> <107811.patch.969356d3aeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107811#discussion_r549407039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Yet another *nix distro fetching program, but less complex";
> +    homepage = "https://github.com/llathasa-veleth/disfetch";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.v ];

```suggestion
    maintainers = [ maintainers.vel ];
```
