From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: add darwin
Date: Thu, 04 Apr 2024 20:07:20 +0000
Message-ID: <236936.rc1552359692@nixpkgs.nixlore.dev>
In-Reply-To: <236936.patch.5035e90ffa0d@nixpkgs.nixlore.dev>
References: <236936@nixpkgs.nixlore.dev> <236936.patch.5035e90ffa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236936#discussion_r1552359692
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -7,5 +7,17 @@
> [...]
> +    "mac": {
> +      "x86_64": {
> +        "url": "https://gitlab.com/librewolf-community/browser/macos/uploads/62a3836df78e94c13455d85abaf521c1/librewolf-113.0.2-1.en-US.mac.x86_64.dmg",
> +        "sha256": "0sncfvxfmrs7ikv03m8xgd0ha58q8j508pf68x2yqkqnyr8anl0w"
> +      },
> +      "aarch64": {
> +        "url": "https://gitlab.com/librewolf-community/browser/macos/uploads/ee6be51c4b9eee802cd7df889bfcf622/librewolf-113.0.2-1.en-US.mac.aarch64.dmg",
> +        "sha256": "1p255g72cjssfsrbnbgfvakdz46p1gi0rpjah7w19b1kvgskx5j2"

`https://gitlab.com/librewolf-community` is now archived use the [bsys6 repository release assets](https://gitlab.com/librewolf-community/browser/bsys6/-/releases) instead.
