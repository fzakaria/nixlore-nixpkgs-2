From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Giara init
Date: Sat, 17 Oct 2020 20:17:36 +0000
Message-ID: <99188.rc506980022@nixpkgs.nixlore.dev>
In-Reply-To: <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev> <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188#discussion_r506980022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with lib; {
> +    description = "Giara is a reddit app, built with Python, GTK and Handy. Created with mobile Linux in mind.";
> +    maintainers = with maintainers; [ atemu ];
> +    homepage = src.homepage;
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
