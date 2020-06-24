From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k4dirstat: init at 3.2.1
Date: Wed, 24 Jun 2020 11:10:55 +0000
Message-ID: <91345.rc444818971@nixpkgs.nixlore.dev>
In-Reply-To: <91345.patch.b5b84be95bc0@nixpkgs.nixlore.dev>
References: <91345@nixpkgs.nixlore.dev> <91345.patch.b5b84be95bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91345#discussion_r444818971
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k4dirstat/default.nix b/pkgs/applications/misc/k4dirstat/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "15xjb80jq6vhzvzx4l341f40d8a23w1334qh6cczqm9adfnzycp7";
> +  };
> +  meta = {
> +    license = with lib.licenses; [ gpl2 ];
> +    description = "A small utility program that sums up disk usage for directory trees";
> +    maintainers = [ lib.maintainers.raboof ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools kxmlgui ];

Shouldn't `kdoctools` and `kxmlgui` be regular `buildInputs`?
