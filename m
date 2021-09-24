From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] in-formant: init at 2021-06-30
Date: Fri, 24 Sep 2021 13:05:14 +0000
Message-ID: <139230.rc715595576@nixpkgs.nixlore.dev>
In-Reply-To: <139230.rc715514008@nixpkgs.nixlore.dev>
References: <139230@nixpkgs.nixlore.dev> <139230.rc715514008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139230#discussion_r715595576
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/in-formant/default.nix b/pkgs/applications/audio/in-formant/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A real-time pitch and formant tracking software";
> +    homepage = "https://github.com/in-formant/in-formant";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ckie ];

I mentioned that in the description:
> - Requires merge of #131526 for maintainer username change.
