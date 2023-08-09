From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Wed, 09 Aug 2023 06:26:04 +0000
Message-ID: <231989.rc1288006060@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1288006060
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pythonImportsCheck = [
> +    "gpib_ctypes.gpib"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Cross-platform Python bindings for the NI GPIB and linux-gpib C interfaces";
> +    homepage = "https://github.com/tivek/gpib_ctypes/";
> +    changelog = "https://github.com/tivek/gpib_ctypes/blob/${version}/HISTORY.rst"

haha sorry, need `;` at the end
