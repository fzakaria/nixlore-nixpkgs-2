From: "shykes" <shykes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dagger: Package may violate trademark policy
Date: Mon, 16 Oct 2023 16:59:47 +0000
Message-ID: <260848.c1764900162@nixpkgs.nixlore.dev>
In-Reply-To: <260848@nixpkgs.nixlore.dev>
References: <260848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260848#issuecomment-1764900162
X-GitHub-Login: shykes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all. Just to summarize for future reference:

- There’s no need to avoid the software for legal reasons: it’s OSI licensed and we have no plan to change that.
- Our build process will change in the future and become more complex and custom, making it likely that downstream source packages will break.
- To avoid being on the hook for supporting downstream breakage that we didn’t cause and don’t have the power to fix, we are asking downstream source packagers to not use the Dagger brand.

There is no “legal minefield”, just a straightforward combination of strict trademark policy + permissive copyright.
