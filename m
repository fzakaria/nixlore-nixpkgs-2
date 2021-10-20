From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Wed, 20 Oct 2021 09:48:48 +0000
Message-ID: <142209.c947507133@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-947507133
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `esrap` packaged with the latest Quicklisp doesn't work with SBCL 2.1.9. See https://github.com/scymtym/parser.common-rules/issues/1. I'll try adding an override for that.
