From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeplane: 1.9.14 -> 1.10.5; refactor
Date: Thu, 24 Nov 2022 16:10:36 +0000
Message-ID: <202372.c1326640458@nixpkgs.nixlore.dev>
In-Reply-To: <202372@nixpkgs.nixlore.dev>
References: <202372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202372#issuecomment-1326640458
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charles-dyfis-net so this commit in 1.10.5 doesn't help for supporting java 1.8 on Linux https://github.com/freeplane/freeplane/commit/3b4e83d9e4a8e8484f920367e86f1ccaafa984a3 ? well we could try overrideAttrs the jdk to 15.

this might require some effort. so i will leave it for now; i may only have time to deal with it 1 to 2 months from now
