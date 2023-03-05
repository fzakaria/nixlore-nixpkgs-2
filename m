From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 05 Mar 2023 16:18:49 +0000
Message-ID: <187303.rc1125694073@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1125683617@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1125683617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1125694073
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

There is no `python3Pkgs`. There is `python310Pkgs`. I just ran a `nixpkgs-review` successfully @ https://github.com/NixOS/nixpkgs/pull/219584#pullrequestreview-1325241857 and I'm on a commit with these changes. Can you give more info because this proposed change doesn't even compile because of `python3Pkgs`?
