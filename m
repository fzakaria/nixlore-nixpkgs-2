From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix TLS errors
Date: Sun, 18 Apr 2021 00:14:11 +0000
Message-ID: <119661.c821906465@nixpkgs.nixlore.dev>
In-Reply-To: <119661@nixpkgs.nixlore.dev>
References: <119661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119661#issuecomment-821906465
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. If you mean "is this broken in 20.09" then I just checked and yes, there's the same problem. I don't know how much anyone uses ostree directly though, and it works fine when used through flatpak for some reason, so it might not be important to backport this fix.
