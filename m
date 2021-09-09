From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tv: init at 0.5.1
Date: Thu, 09 Sep 2021 11:42:08 +0000
Message-ID: <137148.r750225697@nixpkgs.nixlore.dev>
In-Reply-To: <137148@nixpkgs.nixlore.dev>
References: <137148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137148#pullrequestreview-750225697
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137148#issuecomment-916001597)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137148]$ echo '[ { "id": 1, "name": "Graham", "username": "Bret" }, { "id": 2, "name": "Leanne", "username": "Bret" }]' | ./results/tv/bin/tv 
+--+------+--------+
|id|name  |username|
+--+------+--------+
|1 |Graham|Bret    |
|2 |Leanne|Bret    |
+--+------+--------+

```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
