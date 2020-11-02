From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xmljson: init at 0.2.1
Date: Mon, 02 Nov 2020 10:14:23 +0000
Message-ID: <102440.rc515867541@nixpkgs.nixlore.dev>
In-Reply-To: <102440.rc515826680@nixpkgs.nixlore.dev>
References: <102440@nixpkgs.nixlore.dev> <102440.rc515826680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102440#discussion_r515867541
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmljson/default.nix b/pkgs/development/python-modules/xmljson/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "b4158e66aa1e62ee39f7f80eb2fe4f767670ba3c0d5de9804420dc53427fdec8";
> +  };
> +
> +  checkInputs = [
> +    lxml
> +  ];
> +  meta = with lib; {

done.
