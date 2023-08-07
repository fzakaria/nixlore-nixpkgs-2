From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 07 Aug 2023 23:27:20 +0000
Message-ID: <189950.rc1286460560@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1286460560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,207 @@
> [...]
> +    "test_cert_req"
> +    "test_force_https"
> +  ];
> +
> +  meta = {
> +    description = "Python web archiving toolkit for creating and replaying web archives";
> +    homepage = https://github.com/webrecorder/pywb;
> +    license = licenses.gpl3;

Can you please clarify which gpl3? See https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/unclear-gpl.md
