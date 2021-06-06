From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Sun, 06 Jun 2021 18:14:46 +0000
Message-ID: <125677.c855439449@nixpkgs.nixlore.dev>
In-Reply-To: <125677@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#issuecomment-855439449
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:grin: now 2.0.0 fails with

```
rm: cannot remove 'BUILD': No such file or directory
```

you could either make it conditional or add `|| true`
