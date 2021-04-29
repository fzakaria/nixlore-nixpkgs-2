From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: build poppler with NSS to enable PDF signing
Date: Thu, 29 Apr 2021 22:54:32 +0000
Message-ID: <120928.c829647140@nixpkgs.nixlore.dev>
In-Reply-To: <120928@nixpkgs.nixlore.dev>
References: <120928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120928#issuecomment-829647140
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion You mean with `withNSS ? true` as a default, such that it does not need to be explicitly overriden in the callPackage for okular but non-okular users can override it globally?
