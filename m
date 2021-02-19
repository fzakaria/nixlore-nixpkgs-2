From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Fri, 19 Feb 2021 04:29:10 +0000
Message-ID: <112928.c781809470@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781809470
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other important question in my mind is whether it's possible to force a mis-compilation with invalid profile data. If the worse-case scenario from malicious profile data is a slower compiler, that's not too bad.
