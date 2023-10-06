From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildNixShellImage static PATH is too restrictive
Date: Fri, 06 Oct 2023 01:39:08 +0000
Message-ID: <211454.c1749872048@nixpkgs.nixlore.dev>
In-Reply-To: <211454@nixpkgs.nixlore.dev>
References: <211454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211454#issuecomment-1749872048
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fionera Nice! Should definitely be `extraPackages` as a list as the interface, then use `makeBinPath` internally in the function.
