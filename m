From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove superfluous sha256:, convert hash = "sha256:..." to sha256 = "sha256:..."
Date: Thu, 23 Sep 2021 14:29:59 +0000
Message-ID: <139171.rc714856612@nixpkgs.nixlore.dev>
In-Reply-To: <139171.rc714850971@nixpkgs.nixlore.dev>
References: <139171@nixpkgs.nixlore.dev> <139171.rc714850971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139171#discussion_r714856612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs/8.10/git.json b/pkgs/development/compilers/ghcjs/8.10/git.json
> @@ -1,6 +1,6 @@
>  {
>    "url": "https://github.com/obsidiansystems/ghcjs",
>    "rev": "9fc935f2c3ba6c33ec62eb83afc9f52a893eb68c",
> -  "sha256": "sha256:063dmir39c4i1z8ypnmq86g1x2vhqndmdpzc4hyzsy5jjqcbx6i3",
> +  "sha256": "063dmir39c4i1z8ypnmq86g1x2vhqndmdpzc4hyzsy5jjqcbx6i3",

If that is the case then it is reverted with the next update. Not a big deal.
