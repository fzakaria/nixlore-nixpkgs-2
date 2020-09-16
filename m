From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblemail: init at 1.2
Date: Wed, 16 Sep 2020 20:59:58 +0000
Message-ID: <96112.rc489750977@nixpkgs.nixlore.dev>
In-Reply-To: <96112.rc489352962@nixpkgs.nixlore.dev>
References: <96112@nixpkgs.nixlore.dev> <96112.rc489352962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96112#discussion_r489750977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/bubblemail/default.nix b/pkgs/applications/networking/mailreaders/bubblemail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "A DBus service providing a list of the new and unread user’s mail from:";
> +    homepage = "http://bubblemail.free.fr/";
> +    license = licenses.gpl2;

:+1: :+1: :+1:.
