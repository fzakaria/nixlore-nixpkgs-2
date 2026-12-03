From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb: Allow users to customize duktape/js script imports
Date: Thu, 03 Dec 2026 01:04:41 +0000
Message-ID: <102393.c7363923578@nixpkgs.nixlore.dev>
In-Reply-To: <102393@nixpkgs.nixlore.dev>
References: <102393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102393#issuecomment-7363923578
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be closed? gerbera removed `<import-script>` in 3.0.0; with nixpkgs' 3.3.0, `gerbera --check-config` on the config this generates warns `Found extra config file entry '/config/import/scripting/virtual-layout/import-script'`, and the script isn't loaded. Thanks!
