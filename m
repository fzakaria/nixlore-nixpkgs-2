From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: 9.003.05 -> 9.004.01
Date: Thu, 31 Dec 2020 20:18:15 +0000
Message-ID: <106936.c753090481@nixpkgs.nixlore.dev>
In-Reply-To: <106936@nixpkgs.nixlore.dev>
References: <106936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106936#issuecomment-753090481
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`4640338c36af88b74550b995f425921729f0b59f` is the latest commit that mentions r8125 in the kernel.

If I run `git tag --contains=4640338c36af88b74550b995f425921729f0b59f`, I get this:
```
v5.10
v5.10-rc1
v5.10-rc2
v5.10-rc3
v5.10-rc4
v5.10-rc5
v5.10-rc6
v5.10-rc7
v5.11-rc1
v5.9
v5.9-rc1
v5.9-rc2
v5.9-rc3
v5.9-rc4
v5.9-rc5
v5.9-rc6
v5.9-rc7
v5.9-rc8
```

I'm not quite sure how to check which patch versions the r8125 changes made it into.
