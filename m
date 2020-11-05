From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblemail: init at 1.2
Date: Thu, 05 Nov 2020 11:22:14 +0000
Message-ID: <96112.rc517977074@nixpkgs.nixlore.dev>
In-Reply-To: <96112.rc517976210@nixpkgs.nixlore.dev>
References: <96112@nixpkgs.nixlore.dev> <96112.rc517976210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96112#discussion_r517977074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/bubblemail/default.nix b/pkgs/applications/networking/mailreaders/bubblemail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  strictDeps = false;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "A DBus service providing a list of the new and unread user’s mail from:";

Maybe `An extensible mail notification service` as used in the repo would work.
