From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 28 Mar 2023 13:33:34 +0000
Message-ID: <187032.rc1150621827@nixpkgs.nixlore.dev>
In-Reply-To: <187032.patch.5f0eee0e79eb@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.patch.5f0eee0e79eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r1150621827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,192 @@
> [...]
> +    "test_in_interface_as_output"
> +    "test_should_warn_url_not_having_version"
> +  ];
> +  disabledTestPaths = [
> +    # makes pytest freeze 50% of the time
> +    "test/test_interfaces.py"
> +  ];
> +  #pytestFlagsArray = [ "-x" "-W" "ignore" ]; # uncomment me for debugging help

Does that spam log a lot? If not I would like to have it on by default to have the information straight in the logs.
