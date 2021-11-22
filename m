From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adds numerous keepass plugins
Date: Mon, 22 Nov 2021 14:13:54 +0000
Message-ID: <145536.rc754316574@nixpkgs.nixlore.dev>
In-Reply-To: <145536.patch.0e0b0835865c@nixpkgs.nixlore.dev>
References: <145536@nixpkgs.nixlore.dev> <145536.patch.0e0b0835865c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145536#discussion_r754316574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/qrcodeview/default.nix b/pkgs/applications/misc/keepass-plugins/qrcodeview/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +
> +    src = fetchurl {
> +      url = "https://github.com/JanisEst/KeePassQRCodeView/releases/download/v${version}/KeePassQRCodeView.plgx";
> +      sha256 = "e13c9f02bb0d79b479ca0e92490b822b5b88f49bb18ba2954d3bbe0808f46e6d";
> +    };
> +
> +    meta = with lib; {

meta should be last.
