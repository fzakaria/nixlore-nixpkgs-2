From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 09:32:34 +0000
Message-ID: <94686.rc465598095@nixpkgs.nixlore.dev>
In-Reply-To: <94686.rc465528212@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.rc465528212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465598095
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gtg/default.nix b/pkgs/applications/office/gtg/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      GTG is designed with flexibility, adaptability, and ease of use in mind so it can be used as more than just GTD software.
> +      GTG is intended to help you track everything you need to do and need to know, from small tasks to large projects.
> +    ";
> +    homepage = "https://wiki.gnome.org/Apps/GTG";
> +    downloadPage = "https://github.com/getting-things-gnome/gtg/releases";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ oyren ];
> +    platforms = [ "x86_64-linux" ];

It is a python application so `platforms.linux` should likely work.
