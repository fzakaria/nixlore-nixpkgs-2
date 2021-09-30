From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tp-auto-kbbl: init at 0.1.5
Date: Thu, 30 Sep 2021 15:00:28 +0000
Message-ID: <140045.rc719497033@nixpkgs.nixlore.dev>
In-Reply-To: <140045.rc719494537@nixpkgs.nixlore.dev>
References: <140045@nixpkgs.nixlore.dev> <140045.rc719494537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140045#discussion_r719497033
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tp-auto-kbbl/default.nix b/pkgs/tools/system/tp-auto-kbbl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "saibotd";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0db9h15zyz2sq5r1qmq41288i54rhdl30qy08snpsh6sx2q4443y";
> +  };
> +  cargoSha256 = "0m1gcvshbd9cfb0v6f86kbcfjxb4p9cxynmxgi4nxkhaszfyf56c";

Is this really relevant?
