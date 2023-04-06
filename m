From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jiwer: init at 3.0.1
Date: Thu, 06 Apr 2023 06:40:04 +0000
Message-ID: <224464.rc1159345846@nixpkgs.nixlore.dev>
In-Reply-To: <224464.rc1159133464@nixpkgs.nixlore.dev>
References: <224464@nixpkgs.nixlore.dev> <224464.rc1159133464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224464#discussion_r1159345846
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jiwer/default.nix b/pkgs/development/python-modules/jiwer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rapidfuzz
> +    click
> +  ];
> +
> +  pythonImportsCheck = [ "jiwer" ];
> +
> +  meta = with lib; {
> +    description = "JiWER is a simple and fast python package to evaluate an automatic speech recognition system";

#224953
