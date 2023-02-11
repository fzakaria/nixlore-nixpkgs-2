From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 23:59:03 +0000
Message-ID: <215551.c1426902030@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#issuecomment-1426902030
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your detailed look on this PR! I've applied following changes:
- allowed meson to skip libnbd (now it's skipped "natively")
- separated buildInputs and nativeBuildInputs correctly
- Sorted lists and inputs
- removed cmake as it is unused
