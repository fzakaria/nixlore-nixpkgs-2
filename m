From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add openssl to fhsenv
Date: Thu, 06 Jul 2023 09:58:22 +0000
Message-ID: <241784.c1623386071@nixpkgs.nixlore.dev>
In-Reply-To: <241784@nixpkgs.nixlore.dev>
References: <241784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241784#issuecomment-1623386071
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on OpenSSL 1.0.0, which was removed long time ago from steam-run, and is provided by Steam runtime, unlike OpenSSL 1.1.
