From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 03:05:17 +0000
Message-ID: <119281.rc612094769@nixpkgs.nixlore.dev>
In-Reply-To: <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev> <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#discussion_r612094769
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    downloadPage = "https://lbry.com/get/";
> +    changelog = "https://github.com/lbryio/lbry-desktop/blob/master/CHANGELOG.md";
> +    maintainers = with maintainers; [ enderger ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}
> +
> +

```suggestion

```
One superfluous line at end of file
