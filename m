From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: resolve duplicate env vars
Date: Thu, 25 Mar 2021 20:50:05 +0000
Message-ID: <117603.c807462097@nixpkgs.nixlore.dev>
In-Reply-To: <117603@nixpkgs.nixlore.dev>
References: <117603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117603#issuecomment-807462097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could untar the image and look at the config json, to confirm that it only has the expected entries, so no duplicates.

> I think it is enough to confirm that this patch did not break them.

Which is exactly why we need to grow the test suite when we discover new requirements like this.
