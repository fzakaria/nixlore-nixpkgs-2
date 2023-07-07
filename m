From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.array-record: init at 0.4.0
Date: Fri, 07 Jul 2023 21:36:10 +0000
Message-ID: <241469.rc1256505602@nixpkgs.nixlore.dev>
In-Reply-To: <241469.patch.fe111c9311dd@nixpkgs.nixlore.dev>
References: <241469@nixpkgs.nixlore.dev> <241469.patch.fe111c9311dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241469#discussion_r1256505602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "array_record" ];
> +
> +  meta = with lib; {
> +    description = "ArrayRecord is a new file format derived from Riegeli, achieving a new frontier of IO efficiency";
> +    homepage = "https://github.com/google/array_record";
> +    license = licenses.asl20;

Do we need to add ``sourceProvenance = with sourceTypes; [ binaryNativeCode ];``?
