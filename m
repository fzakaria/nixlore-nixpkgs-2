From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Sun, 22 Oct 2023 16:27:45 +0000
Message-ID: <259634.rc1367932834@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.0c1b3cb64aeb@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.0c1b3cb64aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1367932834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdsingleapplication/package.nix b/pkgs/by-name/kd/kdsingleapplication/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = " KDAB's helper class for single-instance policy applications";
> +    homepage = "https://www.kdab.com/";
> +    maintainers = with maintainers; [ hellwolf ];
> +    platforms = platforms.all;
> +    license = licenses.mit;
> +    changelog = "https://github.com/KDAB/${pname}/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/KDAB/KDSingleApplication/releases/tag/v${version}";
```
it's really nice when reviewers can click on links
