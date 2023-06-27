From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecapture: init at 1.4.0
Date: Tue, 27 Jun 2023 10:06:05 +0000
Message-ID: <237607.rc1243487996@nixpkgs.nixlore.dev>
In-Reply-To: <237607.patch.a6446c112e61@nixpkgs.nixlore.dev>
References: <237607@nixpkgs.nixlore.dev> <237607.patch.a6446c112e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237607#discussion_r1243487996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/cutecapture/default.nix b/pkgs/applications/video/cutecapture/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    libusb1
> +    sfml
> +  ];
> +
> +  postPatch =
> +    let
> +      getVersion = writeShellScript "get_version.sh" ''

We can just pipe this instead of creating another derivativion
