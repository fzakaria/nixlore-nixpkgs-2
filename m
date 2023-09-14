From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Thu, 14 Sep 2023 08:49:06 +0000
Message-ID: <254942.c1719028825@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1719028825
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if instead of removing the 3 packages (1 from this PR and 2 others you proposed), we got rid of the entire functionality? It seems pretty pointless to me in general:

I don't know what is the motivation for having this option: `requiredPackages`, required by what? POSIX? In that case I would remove `strace` and replace `nano` with `vi`.
