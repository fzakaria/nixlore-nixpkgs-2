From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create patched versions of python packaging tools to avoid version checks
Date: Thu, 10 Feb 2022 09:08:56 +0000
Message-ID: <158892.c1034668446@nixpkgs.nixlore.dev>
In-Reply-To: <158892@nixpkgs.nixlore.dev>
References: <158892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158892#issuecomment-1034668446
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand quite what you mean here. Do you want that `buildPython*` has an option to disable version checks altogether? Or should it be able to ignore just constraints related to a specific package? `pip` already supports this when building a wheel, and so does `build` https://github.com/NixOS/nixpkgs/pull/105714.
