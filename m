From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.2.0 -> 2.2.1
Date: Sat, 10 Dec 2022 18:09:28 +0000
Message-ID: <205099.r1212596835@nixpkgs.nixlore.dev>
In-Reply-To: <205099@nixpkgs.nixlore.dev>
References: <205099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205099#pullrequestreview-1212596835
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

##### Possible improvements

##### Comments

When I tried `Rack --version` it gave me:

```
Rack's resource directory "ion/res" does not exist. Make sure Rack is correctly installed and launched.
```

I presume this is due to some setup for Rack I have not performed, and should not block the merge?

Reviewed-by: Parasrah <Parasrah@users.noreply.github.com>
