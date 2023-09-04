From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sudo-rs: init at 0.2.0
Date: Mon, 04 Sep 2023 20:32:43 +0000
Message-ID: <252418.rc1315191535@nixpkgs.nixlore.dev>
In-Reply-To: <252418.rc1313660266@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev> <252418.rc1313660266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418#discussion_r1315191535
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo-rs/default.nix b/pkgs/tools/security/sudo-rs/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A memory safe implementation of sudo and su.";
> +    homepage = "https://github.com/memorysafety/sudo-rs";
> +    changelog = "${meta.homepage}/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ nicoo ];
> +    platforms = platforms.linux;

Upstream only tests on (and expects to support) Linux at the moment, so I felt it would be premature to make it available on platform I do not have access to and cannot test for (assuming it even builds)
