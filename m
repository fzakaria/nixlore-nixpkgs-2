From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config suggests invalid Nix
Date: Fri, 17 Mar 2023 00:47:13 +0000
Message-ID: <221510.c1472948185@nixpkgs.nixlore.dev>
In-Reply-To: <221510@nixpkgs.nixlore.dev>
References: <221510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221510#issuecomment-1472948185
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice catch!
`xkbOptions` requires a comma separated string.

I submitted a PR which will fix this issue.
