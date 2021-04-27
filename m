From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tela-icon-theme: init at 2021-01-21
Date: Tue, 27 Apr 2021 12:50:30 +0000
Message-ID: <120660.rc621176639@nixpkgs.nixlore.dev>
In-Reply-To: <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
References: <120660@nixpkgs.nixlore.dev> <120660.patch.1975e5a3262e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120660#discussion_r621176639
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A flat colorful Design icon theme";
> +    homepage = "https://github.com/vinceliuice/tela-icon-theme";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ figsoda ];

Platform is missing.
