From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3-disc-dumper: init at 3.2.3
Date: Tue, 26 Jul 2022 19:27:25 +0000
Message-ID: <182972.rc930337386@nixpkgs.nixlore.dev>
In-Reply-To: <182972.patch.d4ebb556546b@nixpkgs.nixlore.dev>
References: <182972@nixpkgs.nixlore.dev> <182972.patch.d4ebb556546b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182972#discussion_r930337386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ps3-disc-dumper/default.nix b/pkgs/tools/games/ps3-disc-dumper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/13xforever/ps3-disc-dumper";
> +    description = "A handy utility to make decrypted PS3 disc dumps";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ evanjs ];
> +    platforms = with platforms; linux;
> +    mainProgram = "ps3-disc-dumper";

```suggestion
```

that should be the default
