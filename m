From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.34 -> 2.35.1
Date: Tue, 06 Jul 2021 17:56:43 +0000
Message-ID: <108453.c874966465@nixpkgs.nixlore.dev>
In-Reply-To: <108453@nixpkgs.nixlore.dev>
References: <108453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108453#issuecomment-874966465
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade caused a **300x** regression in `strip` performance, making it take minutes instead of seconds:

#129467
