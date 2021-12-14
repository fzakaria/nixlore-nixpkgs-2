From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox high memory usage
Date: Tue, 14 Dec 2021 14:53:57 +0000
Message-ID: <150674.c993623946@nixpkgs.nixlore.dev>
In-Reply-To: <150674@nixpkgs.nixlore.dev>
References: <150674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150674#issuecomment-993623946
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. Comparing `firefox-bin` and `firefox` by opening and closing one of those habr links, the latter eats 600M and doesn't give it back whereas the former frees that memory. I suppose using `firefox-bin` can be a workaround in some circumstances.
