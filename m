From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Wed, 17 Apr 2024 19:14:58 +0000
Message-ID: <231513.c2062028180@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-2062028180
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how relevant this is, but pnpm v9, [released](https://github.com/pnpm/pnpm/releases/tag/v9.0.0) yesterday, included changes to the lockfile format:

> - Lockfile changes:
>   - Lockfile v9 is adopted. This new format has changes for better readability, and better resistence to Git conflicts.
>   - Support for lockfile v5 is dropped. Use pnpm v8 to convert lockfile v5 to lockfile v6 https://github.com/pnpm/pnpm/pull/7470.
