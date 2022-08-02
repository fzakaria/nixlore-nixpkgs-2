From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20220327 -> 20220714
Date: Tue, 02 Aug 2022 20:55:41 +0000
Message-ID: <184742.r1059418159@nixpkgs.nixlore.dev>
In-Reply-To: <184742@nixpkgs.nixlore.dev>
References: <184742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184742#pullrequestreview-1059418159
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, but while building, I noticed it was using just one core.
Adding
```nix
  enableParallelBuilding = true;
```
fixed that.
Shall I do a separate PR for that?
