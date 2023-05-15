From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonup-qt: switch to source build
Date: Mon, 15 May 2023 17:09:16 +0000
Message-ID: <232065.c1548237126@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065#issuecomment-1548237126
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is currently failing because it cannot find PySide6, not sure how to remedy this yet.

```
> ERROR: Could not find a version that satisfies the requirement PySide6-Essentials>=6.3.0 (from protonup-qt) (from versions: none)
> ERROR: No matching distribution found for PySide6-Essentials>=6.3.
```
