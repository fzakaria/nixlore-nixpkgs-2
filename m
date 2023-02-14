From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mongoc: 1.23.1 -> 1.23.2
Date: Tue, 14 Feb 2023 01:26:59 +0000
Message-ID: <216226.c1428967065@nixpkgs.nixlore.dev>
In-Reply-To: <216226@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226#issuecomment-1428967065
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing on darwin
```
fatal error: 'Security/Security.h' file not found
```
Likely missing the Security framework.
