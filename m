From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreterminal: init at 4.2.0
Date: Mon, 19 Jul 2021 18:37:28 +0000
Message-ID: <130334.rc672538676@nixpkgs.nixlore.dev>
In-Reply-To: <130334.r709863124@nixpkgs.nixlore.dev>
References: <130334@nixpkgs.nixlore.dev> <130334.r709863124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130334#discussion_r672538676
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix b/pkgs/applications/terminal-emulators/coreterminal/libcprime/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with lib; {
> +    description = "A library for bookmarking, saving recent activites, managing settings of C-Suite";
> +    homepage = "https://gitlab.com/cubocore/coreapps/libcprime";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ dan4ik605743 ];
> +    platforms = platforms.linux;
> +  };
> +}

Could you move this expression to libraries section. This library also can be used for packaging other cubocore applications.
