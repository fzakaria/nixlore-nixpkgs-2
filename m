From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation version from VERSION file appends a dash (-) to derivation path
Date: Thu, 05 Oct 2023 12:36:43 +0000
Message-ID: <258969.c1748813352@nixpkgs.nixlore.dev>
In-Reply-To: <258969@nixpkgs.nixlore.dev>
References: <258969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258969#issuecomment-1748813352
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like what you need. The example even looks like your use case.

https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L1136

If I am not mistaken it should be available as `lib.fileContents`
