From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sun, 02 Apr 2023 00:04:36 +0000
Message-ID: <224248.rc1155215459@nixpkgs.nixlore.dev>
In-Reply-To: <224248.r1367996534@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.r1367996534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1155215459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openhv/default.nix b/pkgs/games/openhv/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildPhase = ''
> +     cat <<'EOF' > fetch-engine.sh
> +     #!/bin/sh
> +     exit 0
> +     EOF
> +
> +     make RUNTIME=MONO ENGINE_DIRECTORY="${engine}"

```suggestion

  buildPhase = ''
     cat <<'EOF' > fetch-engine.sh
     #!/bin/sh
     exit 0
     EOF

     make RUNTIME=MONO ENGINE_DIRECTORY="${engine}"
```
