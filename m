From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srisum: init at 5.0.0
Date: Mon, 28 Aug 2023 23:13:21 +0000
Message-ID: <250018.rc1308042825@nixpkgs.nixlore.dev>
In-Reply-To: <250018.rc1298798553@nixpkgs.nixlore.dev>
References: <250018@nixpkgs.nixlore.dev> <250018.rc1298798553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250018#discussion_r1308042825
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/srisum/default.nix b/pkgs/tools/misc/srisum/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A command-line utility to compute and check subresource integrity hashes";
> +    homepage = "https://github.com/zkat/srisum-rs";
> +    changelog = "https://github.com/zkat/srisum-rs/raw/v${version}/CHANGELOG.md";
> +    license = with licenses; [ asl20 ];
> +    maintainers = with maintainers; [ pjjw ];
> +  };

@Sigmanificient mind taking another look?
