From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fixes for overrideAttrs (split from #201734)
Date: Fri, 20 Jan 2023 11:33:41 +0000
Message-ID: <211685.c1398256756@nixpkgs.nixlore.dev>
In-Reply-To: <211685@nixpkgs.nixlore.dev>
References: <211685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211685#issuecomment-1398256756
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [report](https://github.com/NixOS/nixpkgs/pull/211685/checks?check_run_id=10769092028) looks great! The relevant numbers are all <1%. (And ignore cpuTime as always, although I wish -10% was true)

If you could add some tests in `pkgs.tests`, this lgtm.
