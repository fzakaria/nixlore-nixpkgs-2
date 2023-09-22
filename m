From: "yelite" <yelite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Fri, 22 Sep 2023 00:01:42 +0000
Message-ID: <213907.rc1333714969@nixpkgs.nixlore.dev>
In-Reply-To: <213907.rc1333662567@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev> <213907.rc1333662567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#discussion_r1333714969
X-GitHub-Login: yelite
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

Updated. Thanks for the help!
