From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 08 May 2025 20:14:49 +0000
Message-ID: <257943.rc2080402445@nixpkgs.nixlore.dev>
In-Reply-To: <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2080402445
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -76,5 +76,6 @@ lib.makeExtensible (
>    }
>    // lib.optionalAttrs config.allowAliases {

I believe this should not be gated under `config.allowAliases` and instead be put in the upper attribute set. That will probably also make ofBorg find it.
