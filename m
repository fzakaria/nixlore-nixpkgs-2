From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Thu, 22 Sep 2022 19:06:41 +0000
Message-ID: <186316.c1255436519@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1255436519
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-09-22 15:16:49)
> @SuperSandro2000 commented on this pull request.
> > +      makeWrapper \
> +        '${nodejs}/bin/node' \
> +        "$out/bin/${pname}-$(basename $toolPath .js)" \
> 
> ```suggestion
>       makeWrapper '${nodejs}/bin/node' \
>         "$out/bin/${pname}-$(basename $toolPath .js)" \
> ```

Amended.
