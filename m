From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinycc: fix for darwin
Date: Thu, 21 Jul 2022 08:15:36 +0000
Message-ID: <181990.c1191184538@nixpkgs.nixlore.dev>
In-Reply-To: <181990@nixpkgs.nixlore.dev>
References: <181990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181990#issuecomment-1191184538
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was working for both x86_64 and aarch64 (IIRC) on the commit we couldn't consistently pull

In it's current state it's broken for both so we'd need to drop tinycc as a dependency for both.

I tried it but the build was taking ages. The build generally takes ages so I'll try it again but it might not actually work
