From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: 3.5.2 -> 3.5.5
Date: Wed, 21 Apr 2021 03:11:52 +0000
Message-ID: <120021.rc617170594@nixpkgs.nixlore.dev>
In-Reply-To: <120021.patch.b9e04c759e07@nixpkgs.nixlore.dev>
References: <120021@nixpkgs.nixlore.dev> <120021.patch.b9e04c759e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120021#discussion_r617170594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -23,7 +24,7 @@
>  # disable modules
>  , alsaSupport   ? true,  alsaLib       ? null
>  , githubSupport ? false, curl          ? null
> -, mpdSupport    ? false, libmpdclient ? null
> +, mpdSupport    ? false, libmpdclient  ? null

```suggestion
, mpdSupport    ? false, libmpdclient
```

Together with the assert is not required within the scope of nixpkgs. Probably something for another PR.
