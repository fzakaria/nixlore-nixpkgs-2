From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.10.8 -> 3.11.2
Date: Tue, 17 Jan 2023 00:24:30 +0000
Message-ID: <200315.c1384694264@nixpkgs.nixlore.dev>
In-Reply-To: <200315@nixpkgs.nixlore.dev>
References: <200315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200315#issuecomment-1384694264
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does the test segfault on x86_64-darwin?

Considering #169956, we should just ignore that failure.

Also the test stopped evaluating due to a combination of #169644 and #201859
