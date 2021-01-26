From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yams: init at 0.7.3
Date: Tue, 26 Jan 2021 22:18:39 +0000
Message-ID: <110887.rc564872669@nixpkgs.nixlore.dev>
In-Reply-To: <110887.patch.5036a877761e@nixpkgs.nixlore.dev>
References: <110887@nixpkgs.nixlore.dev> <110887.patch.5036a877761e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110887#discussion_r564872669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yams/default.nix b/pkgs/applications/audio/yams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Berulacks/yams";
> +    description = "Last.FM scrobbler for MPD";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ccellado ];
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonPackage
