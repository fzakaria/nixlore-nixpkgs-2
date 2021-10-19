From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 20:17:10 +0000
Message-ID: <142218.c947072468@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-947072468
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you remove `gappsWrapperArgs`? This specific to the gnome toolchain.
