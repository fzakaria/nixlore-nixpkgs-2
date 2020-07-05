From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 15:29:48 +0000
Message-ID: <92339.rc449889724@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449886751@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449886751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449889724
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

Correction: It looks like the tests are included in the pypi package, so you might not need to pull the sources directly from the git repo.

@worldofpeace You asked me to do this before for https://github.com/NixOS/nixpkgs/pull/64705. What do you suggest here?
