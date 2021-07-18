From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_1[12].llvm: Disable LBR checks for x64_64
Date: Sun, 18 Jul 2021 08:48:48 +0000
Message-ID: <130495.c882022925@nixpkgs.nixlore.dev>
In-Reply-To: <130495@nixpkgs.nixlore.dev>
References: <130495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130495#issuecomment-882022925
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach has a downside. Since libpfm is not linked against llvm-exegesis, the tool will loose functionality, which no one would expect. The performance related regression test should not be indirectly deactivated by removing libpfm.
Therefor I will close this PR.
