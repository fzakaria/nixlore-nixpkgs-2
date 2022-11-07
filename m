From: "ilmotta" <ilmotta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Mon, 07 Nov 2022 22:16:27 +0000
Message-ID: <193679.rc1015952917@nixpkgs.nixlore.dev>
In-Reply-To: <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.patch.5a61ea31716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1015952917
X-GitHub-Login: ilmotta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      Waku is a suite of privacy-preserving, peer-to-peer messaging protocols.
> +      It removes centralized third parties from messaging, enabling private,
> +      secure, censorship-free communication with no single point of failure.
> +      It provides privacy-preserving capabilities, such as sender anonymity,
> +      metadata protection and unlinkability to personally identifiable information.
> +      Designed for generalized messaging, enabling human-to-human, machine-to-machine or hybrid communication.
> +    '';
> +    branch = "stable";

I couldn't find the `stable` branch in https://github.com/status-im/nwaku/branches/all. Should it be `master` or something else?
