From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sun, 29 Nov 2020 06:17:26 +0000
Message-ID: <91422.c735350075@nixpkgs.nixlore.dev>
In-Reply-To: <91422@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#issuecomment-735350075
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the upstream's disapproval of the patch (they don't want to be limited to GNU Make, that's understandable), it's probably better to use `makeFlags` than a patch.
