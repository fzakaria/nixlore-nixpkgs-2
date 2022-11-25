From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Fri, 25 Nov 2022 23:14:26 +0000
Message-ID: <202754.c1327926328@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1327926328
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, with my latest commit as of 8d7badd689d814ff7b95d5c7ec751c0a6e511f9a, this branch is slightly out of date, sorry about that. JFYI, you'll need to conditionally make `postFixup` only happen on Linux (`postFixup = lib.optionalString stdenv.isLinux ...`), as I'm sure you know
