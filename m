From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix musl
Date: Tue, 20 Dec 2022 10:35:07 +0000
Message-ID: <206434.c1359153791@nixpkgs.nixlore.dev>
In-Reply-To: <206434@nixpkgs.nixlore.dev>
References: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434#issuecomment-1359153791
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this package has the general issue of not respecting stdenv.hostPlatform.isStatic
