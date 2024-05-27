From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_13+: missing llvm-polly
Date: Mon, 27 May 2024 21:37:11 +0000
Message-ID: <205032.c2134069078@nixpkgs.nixlore.dev>
In-Reply-To: <205032@nixpkgs.nixlore.dev>
References: <205032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205032#issuecomment-2134069078
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC this was "fixed" in `llvmPackages_15` and then backported to `llvmPackages_14`: https://github.com/NixOS/nixpkgs/pull/218806.

Leaving this issue open as `llvmPackages_13` still is not built with polly support (unfortunately I cannot update the title/OP accordingly)
