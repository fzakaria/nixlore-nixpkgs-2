From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release: allow nodejs 16 and openssl 1.1 to be cached on Hydra temporarily
Date: Sun, 21 May 2023 06:29:51 +0000
Message-ID: <233024.c1556096833@nixpkgs.nixlore.dev>
In-Reply-To: <233024@nixpkgs.nixlore.dev>
References: <233024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233024#issuecomment-1556096833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unstable I can rather imagine delaying the `knownVulnerabilities` flag until the EOL date, or perhaps even until some vulnerability is suspected.  (On stable this flag is getting a bit of a misnomer unfortunately.)
