From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 27 Apr 2021 21:28:50 +0000
Message-ID: <120937.rc621614036@nixpkgs.nixlore.dev>
In-Reply-To: <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev> <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#discussion_r621614036
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bottom-rs/default.nix b/pkgs/tools/misc/bottom-rs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "1cmz16882dfzsydxwr8glmd68vdqi3c8f11297dppdnw8lzxin95";
> +
> +  meta = with lib; {
> +    description =
> +      "Fantastic (maybe) CLI for translating between bottom and human-readable text";

No need for this to be on multiple lines, IMO.
