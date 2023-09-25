From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 25 Sep 2023 05:10:26 +0000
Message-ID: <189950.rc1335382309@nixpkgs.nixlore.dev>
In-Reply-To: <189950.rc1286460560@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.rc1286460560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1335382309
X-GitHub-Login: anpandey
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

It seems that pywb uses gplv3Plus (https://github.com/webrecorder/pywb) and wombat (also cloned since we're fetching submodules) uses agplv3Plus (https://github.com/webrecorder/wombat/blob/main/LICENSE.md). However, we're not building wombat for the time being but I've still specified both licenses.
