From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] cmake: Fix embedded curl on darwin
Date: Fri, 30 Jul 2021 08:01:24 +0000
Message-ID: <131969.c889713836@nixpkgs.nixlore.dev>
In-Reply-To: <131969@nixpkgs.nixlore.dev>
References: <131969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131969#issuecomment-889713836
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to add SystemConfiguration to the bootstrap closure, and that doesn't work either.

This is actually the same problem as in https://github.com/NixOS/nixpkgs/pull/124502.
