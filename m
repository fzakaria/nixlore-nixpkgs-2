From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Thu, 09 Dec 2021 10:54:15 +0000
Message-ID: <147914.c989739732@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-989739732
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to help from Paul Eggert we now have a patch in GNU Coreutils that fixes this:

* https://lists.gnu.org/archive/html/bug-coreutils/2021-12/msg00008.html
* https://git.savannah.gnu.org/cgit/coreutils.git/commit/?id=e3d1ff04370b3e090e4cfeb8f6cc4a63590a516f

Thanks @autc04 for suggesting this might be specific to `coreutils`. When this gets into a release is anybody's guess.
