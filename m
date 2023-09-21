From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 116.0.5845.179 -> 116.0.5845.187
Date: Thu, 21 Sep 2023 21:45:28 +0000
Message-ID: <254702.c1730343004@nixpkgs.nixlore.dev>
In-Reply-To: <254702@nixpkgs.nixlore.dev>
References: <254702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254702#issuecomment-1730343004
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking a lot into `chromium` over the past two days, I can confidently say, that `chromium` (and `ungoogled-chromium` by proxy) is currently using the _vendored_ version of `libwebp`.

This is by mistake -- yes.
I am planning to send a patch adding the build flag to use our package soon-ish.

But I am just extremely busy right now.
