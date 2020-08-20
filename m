From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r20.03] sigil: 0.9.14 -> 0.9.16, addressing CVE-2019-14452
Date: Thu, 20 Aug 2020 21:39:59 +0000
Message-ID: <95583.c677920081@nixpkgs.nixlore.dev>
In-Reply-To: <95583@nixpkgs.nixlore.dev>
References: <95583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95583#issuecomment-677920081
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt So to just be sure, this one fails (that's `HEAD~` of this PR):

```
$ /nix/store/yifkzcg07kfvasmc1ycc53nav5s3n4kh-sigil-0.9.14/bin/sigil
```

While this one succeeds (that's from this PR):
```
$ /nix/store/w8fp0kmqnqfb4gh8lji6gfrj4am47rh9-sigil-0.9.16/bin/sigil
```

Is that correct?
