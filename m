From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 20 Jan 2022 15:47:03 +0000
Message-ID: <154928.c1017643376@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1017643376
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For systems that have services using different glibc minor versions, #155655 is no replacement for this PR.
For all other systems, it is.
(#155655 only provides access to NSS modules for services using the system glibc.)
But we have to support the multi-glibc use case when nscd is enabled, so this PR is still needed, even with #155655.
