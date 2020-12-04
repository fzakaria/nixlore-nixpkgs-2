From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] gitlab: 13.6.0 -> 13.6.1
Date: Fri, 04 Dec 2020 04:34:11 +0000
Message-ID: <105697.c738558789@nixpkgs.nixlore.dev>
In-Reply-To: <105697@nixpkgs.nixlore.dev>
References: <105697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105697#issuecomment-738558789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues you are seeing are not actually introduced by these commits. They were introduced with https://github.com/NixOS/nixpkgs/pull/104587, which was merged without proper testing.

https://github.com/NixOS/nixpkgs/pull/104896 is still making its way to nixos-20.09 via staging. That and this should fix it in theory, but I haven't tested it.
