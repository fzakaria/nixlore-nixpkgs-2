From: "akssri" <akssri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.apache-beam` build failure on x86_64-linux as of `cf73a86c`
Date: Thu, 23 May 2024 04:26:52 +0000
Message-ID: <248445.c2126206146@nixpkgs.nixlore.dev>
In-Reply-To: <248445@nixpkgs.nixlore.dev>
References: <248445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248445#issuecomment-2126206146
X-GitHub-Login: akssri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the tagged issues have been fixed upstream. apache-beam remains broken in nix though.
I tried removing the patch for dill, but the tests fail for some reason.
