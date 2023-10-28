From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: 1.4.1 -> 1.7.0
Date: Sat, 28 Oct 2023 14:45:18 +0000
Message-ID: <259076.rc1375265260@nixpkgs.nixlore.dev>
In-Reply-To: <259076.patch.cfbbd0b36e4d@nixpkgs.nixlore.dev>
References: <259076@nixpkgs.nixlore.dev> <259076.patch.cfbbd0b36e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259076#discussion_r1375265260
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/package.json b/pkgs/servers/jellyseerr/package.json
> @@ -89,42 +89,41 @@
> [...]
>      "semver": "7.3.8",
>      "sqlite3": "5.1.4",
> -    "swagger-ui-express": "4.6.0",
> -    "swr": "2.0.0",
> -    "typeorm": "0.3.11",
> +    "swagger-ui-express": "4.6.2",
> +    "swr": "2.0.4",
> +    "typeorm": "0.3.12",

reading the release notes it states:
`Before you yarn build please downgrade your typeorm version by yarn add typeorm@0.3.11`
is this intentional?
