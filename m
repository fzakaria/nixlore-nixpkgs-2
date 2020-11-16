From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.10.3 -> 4.11.1
Date: Mon, 16 Nov 2020 22:13:21 +0000
Message-ID: <103954.r531830668@nixpkgs.nixlore.dev>
In-Reply-To: <103954@nixpkgs.nixlore.dev>
References: <103954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103954#pullrequestreview-531830668
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> This fails to launch for me on NixOS, error:

I've force-pushed a fix to add `libxkbcommon` to `rpath`, now it's good to go.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
