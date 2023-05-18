From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Thu, 18 May 2023 14:31:33 +0000
Message-ID: <216003.rc1197902839@nixpkgs.nixlore.dev>
In-Reply-To: <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1197902839
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = {
> +    description = "Open-source KVM software";
> +    longDescription = ''
> +      Input Leap is software that mimics the functionality of a KVM switch.
> +    '';
> +    homepage = "https://github.com/input-leap/input-leap";
> +    downloadPage = "https://github.com/input-leap/input-leap";

I'd like to see this either point to the wiki where the Repology image is linked (IIRC), or to the releases page.
