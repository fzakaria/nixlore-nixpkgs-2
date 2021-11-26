From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: migrate to boost168
Date: Fri, 26 Nov 2021 16:59:08 +0000
Message-ID: <147458.c980145616@nixpkgs.nixlore.dev>
In-Reply-To: <147458@nixpkgs.nixlore.dev>
References: <147458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147458#issuecomment-980145616
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try to get it to compile?

Still fails as appleseed was migrated to python3 as part of https://github.com/NixOS/nixpkgs/pull/131719.
The only better way to fix it is to follow freebsd ports and patch everything. More details: https://github.com/NixOS/nixpkgs/pull/131719#issuecomment-979740898
I don't think switching back to python2 is an option as py2 reached EOL. let me know if you think otherwise
