From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hut: init at unstable-2022-03-02
Date: Wed, 23 Mar 2022 02:32:26 +0000
Message-ID: <162663.rc832791646@nixpkgs.nixlore.dev>
In-Reply-To: <162663.patch.09a1998f2887@nixpkgs.nixlore.dev>
References: <162663@nixpkgs.nixlore.dev> <162663.patch.09a1998f2887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162663#discussion_r832791646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/hut/default.nix b/pkgs/applications/version-management/git-and-tools/hut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    homepage = "https://sr.ht/~emersion/hut/";
> +    description = "A CLI tool for Sourcehut / sr.ht";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;

```suggestion
```
