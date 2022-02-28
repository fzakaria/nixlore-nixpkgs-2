From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyripper: 0.6.2 -> 0.8.0rc3
Date: Mon, 28 Feb 2022 14:42:43 +0000
Message-ID: <161591.rc815950460@nixpkgs.nixlore.dev>
In-Reply-To: <161591.rc815482444@nixpkgs.nixlore.dev>
References: <161591@nixpkgs.nixlore.dev> <161591.rc815482444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161591#discussion_r815950460
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rubyripper/default.nix b/pkgs/applications/audio/rubyripper/default.nix
> @@ -1,26 +1,37 @@
> [...]
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "High quality CD audio ripper";
> -    platforms = platforms.linux;
> -    license = licenses.gpl3;
> +    license = lib.licenses.gpl3;

Got it, thanks!
