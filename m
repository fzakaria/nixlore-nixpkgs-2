From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Tue, 07 Feb 2023 23:00:51 +0000
Message-ID: <209733.rc1099375708@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1098995187@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1098995187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1099375708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  wrapQtAppsHook,
> +  libusb1,
> +  libyamlcpp,
> +  qtlocation,
> +  qtserialport,
> +  qttools,
> +  qtbase,
> +}:

If we are actively using two contradicting formatters it will be a complete mess.

Also the rfc is now almost open for almost 20 months and lost itself in endless, unproductive discussion also known as bikesheeding.
We are saying it will be there for many months but it is not really feeling like it is coming in the next month(s).
