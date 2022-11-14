From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 11:59:18 +0000
Message-ID: <201135.c1313569398@nixpkgs.nixlore.dev>
In-Reply-To: <201135@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#issuecomment-1313569398
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You usually reference the individual deps as inputs and inherit them from `darwin` in `all-packages`'s `callPackage`.

@NobbZ do you have access to a Darwin machine? Otherwise limit the support to Linux and someone else can add support for Darwin later.
