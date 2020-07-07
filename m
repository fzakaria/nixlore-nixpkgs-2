From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: init at 0.1.1
Date: Tue, 07 Jul 2020 16:24:54 +0000
Message-ID: <92480.rc450990236@nixpkgs.nixlore.dev>
In-Reply-To: <92480.rc450648833@nixpkgs.nixlore.dev>
References: <92480@nixpkgs.nixlore.dev> <92480.rc450648833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92480#discussion_r450990236
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    desktopName = "BeamerPresenter";
> +    genericName = "Beamer presentation viewer";
> +    comment = "Simple dual screen pdf presentation software";
> +    icon = "beamerpresenter";
> +    categories = "Office;";
> +    exec = "beamerpresenter %F";
> +    mimeType = "application/pdf;application/x-pdf;";
> +  };

Good idea; I opened a PR upstream: https://github.com/stiglers-eponym/BeamerPresenter/pull/4
