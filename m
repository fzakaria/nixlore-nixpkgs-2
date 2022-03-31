From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre: fix hardwired reference to /usr/bin/file in configure
Date: Thu, 31 Mar 2022 07:39:18 +0000
Message-ID: <166539.c1084209626@nixpkgs.nixlore.dev>
In-Reply-To: <166539@nixpkgs.nixlore.dev>
References: <166539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166539#issuecomment-1084209626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure which occurs without this commit can be found [here](https://logs.nix.ci/?attempt_id=eeeefd2c-7df3-4852-97e9-c2063960f67b&key=nixos%2Fnixpkgs.166484):

```
./configure: line 9843: /usr/bin/file: No such file or directory
./configure: line 9851: /usr/bin/file: No such file or directory
./configure: line 9859: /usr/bin/file: No such file or directory
```

leading to:

```
checking whether to build shared libraries... no
```
