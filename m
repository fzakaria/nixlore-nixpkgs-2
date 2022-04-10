From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 06:57:49 +0000
Message-ID: <168089.rc846725984@nixpkgs.nixlore.dev>
In-Reply-To: <168089.rc846717804@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.rc846717804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846725984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/espeakup/default.nix b/pkgs/applications/accessibility/espeakup/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "espeakup";
> +    rev = "569e9f5b0edbf427c5b877912ac4f016efd6a492";
> +    sha256 = "sha256:0lmjwafvfxy07zn18v3dzjwwpnid2xffgvy2dzlwkbns8gb60ds2";
> +  };
> +
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +
> +  nativeBuildInputs = [ meson ninja pkg-config cmake alsaLib systemd ];

Looks like the dependencies are still in `nativeBuildInputs`.
