From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Mon, 15 May 2023 07:50:05 +0000
Message-ID: <231393.r1425958258@nixpkgs.nixlore.dev>
In-Reply-To: <231393@nixpkgs.nixlore.dev>
References: <231393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231393#pullrequestreview-1425958258
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is fine with me for now, but in the (unlikely) event it ends up not making it into the mainline, we can't keep it around forever and will have to continue to monitor what happens upstream.

I'd expect it to make it into a stable kernel within the next two weeks, but if you want the patch applied in the meantime we can do it. (It sounds like a very annoying bug.)

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
