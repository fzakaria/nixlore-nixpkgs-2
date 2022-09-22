From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pomodoro: init at 0.1.0
Date: Thu, 22 Sep 2022 09:09:42 +0000
Message-ID: <182212.rc977402101@nixpkgs.nixlore.dev>
In-Reply-To: <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
References: <182212@nixpkgs.nixlore.dev> <182212.patch.37b39a41a58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182212#discussion_r977402101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomodoro/default.nix b/pkgs/applications/misc/pomodoro/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
> +  };
> +
> +  cargoSha256 = "uRwKIWqhtlB0CezcmVBgGEUqCbrmZNTHodLe3BylxZo=";
> +
> +  meta = with lib; {
> +    description =
> +      "A simple CLI pomodoro timer using desktop notifications written in Rust";

```suggestion
    description = "A simple CLI pomodoro timer using desktop notifications written in Rust";
```
