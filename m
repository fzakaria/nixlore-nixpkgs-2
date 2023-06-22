From: "CaitlinDavitt" <CaitlinDavitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd-notification: init at 0.8.7
Date: Thu, 22 Jun 2023 14:08:45 +0000
Message-ID: <239104.rc1238588406@nixpkgs.nixlore.dev>
In-Reply-To: <239104.rc1238213528@nixpkgs.nixlore.dev>
References: <239104@nixpkgs.nixlore.dev> <239104.rc1238213528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239104#discussion_r1238588406
X-GitHub-Login: CaitlinDavitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-notification/default.nix b/pkgs/tools/audio/mpd-notification/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    mkdir -p $out/lib/systemd/user
> +    cp systemd/mpd-notification.service $out/lib/systemd/user
> +  '';
> +
> +   meta = with lib; {
> +    description = "Notifications for mpd";
> +    homepage = "https://github.com/eworm-de/mpd-notification";
> +    license = licenses.gpl3;

Hey Apfel, I think I have done everything you requested. Thanks for reviewing my first PR
