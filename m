From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.2.2 -> 2021.2.3
Date: Thu, 11 Feb 2021 17:13:48 +0000
Message-ID: <112772.c777651258@nixpkgs.nixlore.dev>
In-Reply-To: <112772@nixpkgs.nixlore.dev>
References: <112772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112772#issuecomment-777651258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expanded on the commit message. The reasoning is that we can more closely replicate the upstreams testing environment this way. I've reenabled previously failing tests that are likely to have been caused by race conditions.
