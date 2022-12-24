From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 12:40:08 +0000
Message-ID: <207547.c1364524096@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364524096
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or, is there any specific reason that you cannot resort to nscd?

This variant doesn't work.
The nss libraries are only looked for in the glibc directory.
