From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Giara init
Date: Sat, 31 Oct 2020 10:47:43 +0000
Message-ID: <99188.rc515483908@nixpkgs.nixlore.dev>
In-Reply-To: <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev> <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188#discussion_r515483908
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
> +    description = "A Reddit app, built with Python, GTK and Handy. Created with mobile Linux in mind.";
> +    maintainers = with maintainers; [ atemu ];
> +    homepage = src.meta.homepage;
> +    license = licenses.gpl3Only;

https://gitlab.gnome.org/World/giara/-/blob/d77729716db13c0c555ecefe4f5b3db371927d38/meson.build#L11
