From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: init at 1.13.2
Date: Sun, 19 Mar 2023 04:09:37 +0000
Message-ID: <221907.rc1141252894@nixpkgs.nixlore.dev>
In-Reply-To: <221907.patch.6f92449add95@nixpkgs.nixlore.dev>
References: <221907@nixpkgs.nixlore.dev> <221907.patch.6f92449add95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221907#discussion_r1141252894
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/remote-exec/default.nix b/pkgs/tools/misc/remote-exec/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [
> +    rsync # for some reason it doesn't work when put in checkInputs
> +  ];
> +
> +  meta = with lib; {
> +    description = "Work with remote hosts seamlessly via rsync and ssh. Code locally, build and execute remotely";
> +    homepage = "https://github.com/remote-cli/remote";
> +    platform = platforms.all;

```suggestion
```

The correct name is `platforms`.
Also we don't set platforms on Python packages (except for restricting them).
