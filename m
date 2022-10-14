From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagger: init at 2022.10.3
Date: Fri, 14 Oct 2022 13:56:38 +0000
Message-ID: <195833.rc995791380@nixpkgs.nixlore.dev>
In-Reply-To: <195833.patch.e78914ab9dd2@nixpkgs.nixlore.dev>
References: <195833@nixpkgs.nixlore.dev> <195833.patch.e78914ab9dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195833#discussion_r995791380
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tagger/default.nix b/pkgs/applications/audio/tagger/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    wrapGAppsHook4
> +    appstream-glib

Since there is no `find_program('appstream-util')` we can remove this

```suggestion
```
