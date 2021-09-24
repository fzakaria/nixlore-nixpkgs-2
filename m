From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] in-formant: init at 2021-06-30
Date: Fri, 24 Sep 2021 10:53:10 +0000
Message-ID: <139230.rc715514008@nixpkgs.nixlore.dev>
In-Reply-To: <139230.patch.e694aebd1057@nixpkgs.nixlore.dev>
References: <139230@nixpkgs.nixlore.dev> <139230.patch.e694aebd1057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139230#discussion_r715514008
X-GitHub-Login: bobby285271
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

Please add yourself to `maintainers/maintainer-list.nix` with a separate commit `maintainers: add ckie`.
