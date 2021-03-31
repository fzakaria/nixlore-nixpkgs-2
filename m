From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle-dl: init at 2.1.2.5
Date: Wed, 31 Mar 2021 00:30:00 +0000
Message-ID: <118087.rc604515967@nixpkgs.nixlore.dev>
In-Reply-To: <118087.patch.9a65c61b0394@nixpkgs.nixlore.dev>
References: <118087@nixpkgs.nixlore.dev> <118087.patch.9a65c61b0394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118087#discussion_r604515967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/moodle-dl/default.nix b/pkgs/tools/networking/moodle-dl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/C0D3D3V/Moodle-Downloader-2";
> +    maintainers = [ maintainers.kmein ];
> +    description = "A Moodle downloader that downloads course content fast from Moodle";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonApplication
