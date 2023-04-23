From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomsocks: init at unstable-2023-04-05
Date: Sun, 23 Apr 2023 09:46:49 +0000
Message-ID: <224793.rc1174547452@nixpkgs.nixlore.dev>
In-Reply-To: <224793.patch.a5165e99c800@nixpkgs.nixlore.dev>
References: <224793@nixpkgs.nixlore.dev> <224793.patch.a5165e99c800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224793#discussion_r1174547452
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phantomsocks/default.nix b/pkgs/tools/networking/phantomsocks/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-c0NQfZuMMWz1ASwFBcpMNjxZwXLo++gMYBiNgvT8ZLQ=";
> +
> +  meta = with lib;{
> +    homepage = "https://github.com/macronut/phantomsocks";
> +    description = "A cross-platform proxy client/server for Linux/Windows/macOS";
> +    license = licenses.lgpl3;

One more nitpick: `lgpl3` is deprecated, please choose `lgpl3Plus` or `lgpl3Only` after carefully inspecting the upstream license.
