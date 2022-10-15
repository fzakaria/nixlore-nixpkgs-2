From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: drop alias, don't throw
Date: Sat, 15 Oct 2022 10:04:29 +0000
Message-ID: <192870.c1279710918@nixpkgs.nixlore.dev>
In-Reply-To: <192870@nixpkgs.nixlore.dev>
References: <192870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192870#issuecomment-1279710918
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to fix the problem by reverting the removals and throws: #196001

> This is not okay!

If we don't provide a window during which things *don't break*, we're inevitably causing a lot of pain, especially when 3rd party projects are involved. I explain it in a bit more detail in the PR.
