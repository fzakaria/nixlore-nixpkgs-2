From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.0.4 -> 5.0.5
Date: Mon, 08 Mar 2021 08:43:54 +0000
Message-ID: <115386.rc589252696@nixpkgs.nixlore.dev>
In-Reply-To: <115386.patch.8546d9083dfd@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev> <115386.patch.8546d9083dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386#discussion_r589252696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
> @@ -12,8 +12,7 @@
>  OWNER = "fcitx"
>  
>  def get_latest_tag(repo, owner=OWNER):
> -    r = requests.get( 'https://api.github.com/repos/{}/{}/tags'.format(owner,repo)
> -                    , auth=('poscat', 'db5e6fd16d0eb8c36385d3d944e058a1178b4265'))

Did you revoke that token?
