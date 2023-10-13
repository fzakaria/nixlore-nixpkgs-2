From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Fri, 13 Oct 2023 18:49:53 +0000
Message-ID: <260675.c1762034354@nixpkgs.nixlore.dev>
In-Reply-To: <260675@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#issuecomment-1762034354
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of how the fortify hardening is implemented in the fortify-headers for musl.
