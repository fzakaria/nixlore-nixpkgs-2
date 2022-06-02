From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Thu, 02 Jun 2022 19:09:31 +0000
Message-ID: <147503.rc888297016@nixpkgs.nixlore.dev>
In-Reply-To: <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev> <147503.patch.1bab0eb399a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#discussion_r888297016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/fmtoy/default.nix b/pkgs/tools/audio/fmtoy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater {
> +    url = "https://github.com/vampirefrog/fmtoy.git";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/vampirefrog/fmtoy";
> +    description = "Tools for FM voices for Yamaha YM chips (OPL, OPM and OPN series)";
> +    license = licenses.unfree; # Unknown license situation

```suggestion
    # Unknown license situation https://github.com/vampirefrog/fmtoy/issues/1
    license = licenses.unfree;
```
