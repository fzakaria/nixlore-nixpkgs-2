From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Tue, 04 Jul 2023 14:19:19 +0000
Message-ID: <240419.r1512988107@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#pullrequestreview-1512988107
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM modulo retry logic which is static rather than following exponential backoff techniques which I think are required on the long run.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
