From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cpython: 3.9.6 -> 3.9.7; 3.8.11 -> 3.8.12; 3.7.11-> 3.7.12; 3.6.14 -> 3.6.15; 3.10.0-rc1 -> 3.10.0
Date: Sat, 16 Oct 2021 18:02:44 +0000
Message-ID: <136254.c944970035@nixpkgs.nixlore.dev>
In-Reply-To: <136254@nixpkgs.nixlore.dev>
References: <136254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136254#issuecomment-944970035
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two for `freezegun`:
- one due to asyncio, https://github.com/spulec/freezegun/issues/398,
- one about static methods, https://github.com/spulec/freezegun/issues/396
