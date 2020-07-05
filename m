From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 16:57:39 +0000
Message-ID: <92339.rc449897683@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449887699@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449887699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449897683
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feeds/default.nix b/pkgs/applications/networking/feedreaders/feeds/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    };
> +
> +    propagatedBuildInputs = with python3.pkgs; [
> +      requests
> +      six
> +    ];
> +
> +    doCheck = false;

I think this is in context of `listparser`. I just added a commit that runs the tests based on what I found in `tox.ini`. The test suite however fails :-(. Maybe I'm missing something obvious but based on the output I really don't understand why.. Any ideas what's happening?
