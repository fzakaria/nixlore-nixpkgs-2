From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Fri, 20 Aug 2021 10:42:15 +0000
Message-ID: <134921.rc692849721@nixpkgs.nixlore.dev>
In-Reply-To: <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev> <134921.patch.5fbe2575c938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#discussion_r692849721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  cargoSha256 = "1f5cn0ncwj869snil4fid2ybm09dngj13ls5h0wbqp9ypk9097bq";
> +
> +  meta = {
> +    description = "Fast and multi-platform Spotify client with native GUI";
> +    homepage = "https://github.com/jpochyla/${pname}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
  meta = with lib; {
    description = "Fast and multi-platform Spotify client with native GUI";
    homepage = "https://github.com/jpochyla/psst";
    license = licenses.mit;
    platforms = platforms.all;
```
Missing maintainer.
