From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 4.6.2 -> 5.0.3
Date: Wed, 03 Nov 2021 09:57:07 +0000
Message-ID: <144266.rc741769024@nixpkgs.nixlore.dev>
In-Reply-To: <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
References: <144266@nixpkgs.nixlore.dev> <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144266#discussion_r741769024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -1,105 +1,90 @@
> [...]
>            url = "https://releases.mattermost.com/desktop/${version}/${pname}-${version}-linux-ia32.tar.gz";
> -          sha256 = "04jv9hkmkh0jipv0fjdprnp5kmkjvf3c0fah6ysi21wmnmp5ab3m";
> +          sha256 = "0y48yd0qxkcz3vv62m9qg2qmji563nbpb17lragk1ykxvj32373g";
>          }
> -      else
> -        throw "Mattermost-Desktop is not currently supported on ${stdenv.hostPlatform.system}";
> +    else
> +      throw "Mattermost-Desktop is not currently supported on ${stdenv.hostPlatform.system}";

Maybe we could use a set instead of an if else chain.
