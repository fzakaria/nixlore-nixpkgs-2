From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Tue, 16 Mar 2021 11:44:35 +0000
Message-ID: <116302.c800188774@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#issuecomment-800188774
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other packages are broken by extlib 1.7.8 we also need to care about. See the linked PR for a discussion of possible solutions. It seems we may need to keep to versions around after all if haxe 4.2.1 can't be made to work with a (patched) version of extlib 1.7.7.
