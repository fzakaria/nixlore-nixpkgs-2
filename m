From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: 6.0.3 -> 6.1.1
Date: Wed, 04 Jan 2023 02:35:29 +0000
Message-ID: <208529.c1370422446@nixpkgs.nixlore.dev>
In-Reply-To: <208529@nixpkgs.nixlore.dev>
References: <208529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208529#issuecomment-1370422446
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 6.0 branch is still supported and currently at 6.0.3. I'm not sure if 6.1 introduced any security fixes but you're right, we shouldn't backport it and stay with 6.0 on NixOS 22.11

what is the correct way to get this visible in stable? currently wordpress gives a noisy upgrade banner on a bunch of pages, and silencing that would be very nice. does it make sense to do a `pkgs.wordpress_6_1`?
