From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Mon, 07 Feb 2022 15:43:25 +0000
Message-ID: <158461.c1031611639@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1031611639
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rather than pollute the attribute namespace of every package with a magic attribute.

I am well aware and I agree that we shouldn't add attributes lightly, though we have to consider:
Is it pollution or convenience for a very common use case?
Is it magic or merely a derived attribute similar to the outputs and `drvPath`?

In my view, the brevity is worth it.
That's a rare statement from someone who prefers `previous` over `prev`.
