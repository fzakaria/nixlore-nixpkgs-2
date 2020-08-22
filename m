From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.5 -> 6.7; fix cross compiling
Date: Sat, 22 Aug 2020 18:21:32 +0000
Message-ID: <95910.c678674699@nixpkgs.nixlore.dev>
In-Reply-To: <95910@nixpkgs.nixlore.dev>
References: <95910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95910#issuecomment-678674699
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it is *just* used for bootstrapping, maybe the cross + non-interactive case won't occur very often in practice.

That cross patch looks very innocuous. Maybe we should try to always apply it? This is a mass rebuild already.
