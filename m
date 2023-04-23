From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 23:32:03 +0000
Message-ID: <227765.c1519194924@nixpkgs.nixlore.dev>
In-Reply-To: <227765@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#issuecomment-1519194924
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous `patchShebangs .` was too indiscriminate and caused scripts intended to be run inside the Darling sandbox to be patched as well. Also added a check to make sure that the Darling sysroot doesn't contain references to the Nix store (except for mldr).
