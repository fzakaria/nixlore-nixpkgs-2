From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: split C++ library into separate output
Date: Sat, 18 Feb 2023 21:26:59 +0000
Message-ID: <216534.c1435772645@nixpkgs.nixlore.dev>
In-Reply-To: <216534@nixpkgs.nixlore.dev>
References: <216534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216534#issuecomment-1435772645
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really intentional, I'd say it is okay. Headers are quite small and probably do not warrant another output to separate C library and headers. C++ library, on other hand, pulls gcc into the closure, so I'd rather have it separately.
