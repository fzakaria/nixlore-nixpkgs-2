From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.25.0, pythonPackages.oelint-parser: init at 2.11.3
Date: Sun, 24 Sep 2023 11:45:56 +0000
Message-ID: <256990.rc1335167001@nixpkgs.nixlore.dev>
In-Reply-To: <256990@nixpkgs.nixlore.dev>
References: <256990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256990#discussion_r1335167001
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oe/oelint-adv/Revert-urllib3-bump.patch b/pkgs/by-name/oe/oelint-adv/Revert-urllib3-bump.patch
> @@ -0,0 +1,26 @@
> [...]
> + anytree ~= 2.9
> + colorama ~= 0.4
> + oelint-parser ~= 2.11
> +-urllib3 ~= 2.0
> +-wheel ~= 0.41
> +\ No newline at end of file
> ++urllib3
> ++wheel ~= 0.41

Can you please use `pythonRelaxDepsHook` instead?
