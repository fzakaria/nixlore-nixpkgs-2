From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Sun, 02 Oct 2022 12:14:19 +0000
Message-ID: <194019.rc985230070@nixpkgs.nixlore.dev>
In-Reply-To: <194019.patch.c84f0b30b845@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.patch.c84f0b30b845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r985230070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A precise CD audio grabber for creating perfect quality rips using CD and DVD drives";
> +    homepage = "https://www.exactaudiocopy.de/";
> +    changelog = "https://www.exactaudiocopy.de/en/index.php/resources/whats-new/whats-new/";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.brendanreis ];
> +    platforms = platforms.all;

```suggestion
    platforms = wine.meta.platorms;
```
