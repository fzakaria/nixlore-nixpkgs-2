From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mympd: init at 6.8.1
Date: Thu, 26 Nov 2020 02:22:39 +0000
Message-ID: <96673.rc530736994@nixpkgs.nixlore.dev>
In-Reply-To: <96673.patch.c012b79c0435@nixpkgs.nixlore.dev>
References: <96673@nixpkgs.nixlore.dev> <96673.patch.c012b79c0435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96673#discussion_r530736994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mympd/default.nix b/pkgs/applications/audio/mympd/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # similarly here
> +    "-DCMAKE_INSTALL_LOCALSTATEDIR=/var/lib/mympd"
> +  ];
> +  # See https://github.com/jcorporation/myMPD/issues/315
> +  hardeningDisable = [ "strictoverflow" ];
> +
> +  meta = {
> +    homepage = "https://jcorporation.github.io/myMPD/";

```suggestion
    homepage = "https://jcorporation.github.io/mympd";
```

Your link 404s.
