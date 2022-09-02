From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovmfvartool: init at unstable-2021-06-16
Date: Fri, 02 Sep 2022 01:16:24 +0000
Message-ID: <189216.rc961211556@nixpkgs.nixlore.dev>
In-Reply-To: <189216.patch.22bedaa70914@nixpkgs.nixlore.dev>
References: <189216@nixpkgs.nixlore.dev> <189216.patch.22bedaa70914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189216#discussion_r961211556
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ovmfvartool/default.nix b/pkgs/applications/virtualization/ovmfvartool/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -m 755 ovmfvartool $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Parse and generate OVMF_VARS.fd from Yaml";
> +    homepage = "https://github.com/hlandau/ovmfvartool";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ baloo ];

Can you add me as a maintainer please?
