From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] indicator-sound-switcher: init at 2.3.6
Date: Mon, 24 Jan 2022 00:05:19 +0000
Message-ID: <147413.rc790351335@nixpkgs.nixlore.dev>
In-Reply-To: <147413.patch.6b4687595a71@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev> <147413.patch.6b4687595a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413#discussion_r790351335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    owner = "yktoo";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "APU8Y0xUhRd9RbMSG9TD0TBvFLu/VlLGauf56z8gZDw=";
> +  };
> +
> +  postPatch = ''
> +    ls -lah lib

```suggestion
```
