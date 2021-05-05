From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniaudicle: init at 1.3.5.2
Date: Wed, 05 May 2021 21:31:43 +0000
Message-ID: <121337.rc626912581@nixpkgs.nixlore.dev>
In-Reply-To: <121337.patch.24d8862e70b7@nixpkgs.nixlore.dev>
References: <121337@nixpkgs.nixlore.dev> <121337.patch.24d8862e70b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121337#discussion_r626912581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/miniaudicle/default.nix b/pkgs/applications/audio/miniaudicle/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildFlags = [ "linux-${audioBackend}" ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "A light-weight integrated development environment for the ChucK digital audio programming language";
> +    homepage = "http://audicle.cs.princeton.edu/mini/";
> +    downloadPage = "http://audicle.cs.princeton.edu/mini/linux/";

```suggestion
    homepage = "https://audicle.cs.princeton.edu/mini/";
    downloadPage = "https://audicle.cs.princeton.edu/mini/linux/";
```
