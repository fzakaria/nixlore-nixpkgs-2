From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Fri, 31 Dec 2021 09:32:45 +0000
Message-ID: <152869.c1003323149@nixpkgs.nixlore.dev>
In-Reply-To: <152869@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#issuecomment-1003323149
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on darwin ofborg but they passed for me locally.

Probably a sandboxing issue, `__darwinAllowLocalNetworking` may fix it (may still fail on hydra anyway) but I'm fine with just setting `doCheck = !stdenv.isDarwin`.
