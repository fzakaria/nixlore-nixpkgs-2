From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Thu, 24 Aug 2023 21:20:40 +0000
Message-ID: <246244.c1692426630@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1692426630
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to add `hardeningDisable = [ "fortify3" ];` for `pkgsMusl.thunderbird-unwrapped` to build on staging-next
