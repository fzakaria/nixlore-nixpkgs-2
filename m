From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 14:55:59 +0000
Message-ID: <92339.rc449886751@nixpkgs.nixlore.dev>
In-Reply-To: <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.patch.35c588addba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449886751
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      homepage = "https://github.com/kurtmckee/listparser";
> +      license = licenses.lgpl3;
> +      maintainers = [
> +        maintainers.pbogdan
> +      ];
> +      platforms = platforms.linux;
> +    };
> +  };

It might be better to move this into `pkgs/development/python-modules/listparser` to separate this from Gnome Feeds, and so it can be used by other packages in the future.

I would also recommend directly pulling the sources from https://github.com/kurtmckee/listparser to run the tests.
