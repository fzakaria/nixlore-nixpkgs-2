From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-plugins/purple-mm-sms: init at 0.1.7
Date: Sun, 04 Jul 2021 14:37:59 +0000
Message-ID: <129230.rc663513468@nixpkgs.nixlore.dev>
In-Reply-To: <129230.rc663500824@nixpkgs.nixlore.dev>
References: <129230@nixpkgs.nixlore.dev> <129230.rc663500824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129230#discussion_r663513468
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-mm-sms/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ glibmm pidgin modemmanager ];
> +
> +  meta = with lib; {
> +    homepage = "https://source.puri.sm/Librem5/purple-mm-sms";
> +    description = "A libpurple plugin for sending and receiving SMS via Modemmanager";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

Done.
