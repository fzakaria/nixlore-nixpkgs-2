From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectre-cli: init at unstable-2022-02-05
Date: Fri, 27 May 2022 11:46:58 +0000
Message-ID: <174811.c1139543844@nixpkgs.nixlore.dev>
In-Reply-To: <174811@nixpkgs.nixlore.dev>
References: <174811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174811#issuecomment-1139543844
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that the test-suite [fails on ARM64](https://github.com/NixOS/nixpkgs/pull/174811/checks?check_run_id=6623982987) and have opened [this issue](https://gitlab.com/spectre.app/cli/-/issues/27) upstream.

You should set `platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];`. Once the issue is fixed upstream you can update the package and specify `platforms = platforms.all;`.
