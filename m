From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Fri, 11 Aug 2023 00:57:56 +0000
Message-ID: <248278.c1674100715@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1674100715
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hacked on improved recursive type deprecation today, which does indeed work correctly and shouldn't infinite rec: https://github.com/NixOS/nixpkgs/pull/248444
