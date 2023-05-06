From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [Backport release-22.11] llvmPackages_15: init at `15.0.7`
Date: Sat, 06 May 2023 21:16:42 +0000
Message-ID: <213092.c1537224885@nixpkgs.nixlore.dev>
In-Reply-To: <213092@nixpkgs.nixlore.dev>
References: <213092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213092#issuecomment-1537224885
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, strange that CI didn't catch this... :o I guess our CI still needs a bit of work.

I coincidentally noticed this when backporting `llvmPackages_16` and was already surprised that it affects `llvmPackages_15` as well (I simply ran `nix-instantiate -A llvmPackages_15` for a quick eval test). It's fixed now as I've included `libcxxrt` in #230327.

Thanks @max-privatevoid for catching this! :)
