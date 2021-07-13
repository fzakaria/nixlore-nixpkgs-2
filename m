From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Tue, 13 Jul 2021 18:22:50 +0000
Message-ID: <126558.c879303856@nixpkgs.nixlore.dev>
In-Reply-To: <126558@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#issuecomment-879303856
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think let's merge this now. We can make Duktape the default runner when libproxy makes a new release with it. Even if we go with WebKit, we still need the ability to disable JavaScript as it doesn't build on riscv64 at the moment.
