From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Thu, 21 Sep 2023 22:33:18 +0000
Message-ID: <213907.rc1333662567@nixpkgs.nixlore.dev>
In-Reply-To: <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev> <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#discussion_r1333662567
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7519,6 +7519,8 @@ self: super: with self; {
>      protobuf = protobuf3;
>    };
>  
> +  onnx-graphsurgeon = callPackage ../development/python-modules/onnx-graphsurgeon { };
> +

Could you reword this commit and pull title into `python3Packages.onnx-graphsurgeon: init at 0.3.25` ?
