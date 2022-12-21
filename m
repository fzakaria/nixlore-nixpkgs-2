From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 07:16:04 +0000
Message-ID: <207061.c1360940897@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1360940897
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some questions:

- Does this work when cross-compiling?
- Are there any implications for content-addressed derivations with this?
