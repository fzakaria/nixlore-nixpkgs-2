From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coercer: init at 1.6
Date: Wed, 21 Sep 2022 07:16:44 +0000
Message-ID: <192023.rc976130011@nixpkgs.nixlore.dev>
In-Reply-To: <192023.rc974980242@nixpkgs.nixlore.dev>
References: <192023@nixpkgs.nixlore.dev> <192023.rc974980242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192023#discussion_r976130011
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/coercer/default.nix b/pkgs/tools/security/coercer/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    impacket
> +  ];
> +
> +  pythonImportsCheck = [
> +    " coercer "

Thanks for the feedback.
