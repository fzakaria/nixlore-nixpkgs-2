From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Thu, 14 Jul 2022 01:52:57 +0000
Message-ID: <162738.c1183866163@nixpkgs.nixlore.dev>
In-Reply-To: <162738@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#issuecomment-1183866163
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found out that instead of the script above you can just disable bytecode verification with those flags `-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote` and made a small MR separately which hopefully requires minimal review, so that a working version of the package is present in pkgs
