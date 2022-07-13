From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: fix failing evaluation on platforms other than x86_64-linux
Date: Wed, 13 Jul 2022 12:54:15 +0000
Message-ID: <181360.c1183187739@nixpkgs.nixlore.dev>
In-Reply-To: <181360@nixpkgs.nixlore.dev>
References: <181360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181360#issuecomment-1183187739
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output of `nix-env -f $PWD -qaP`

aarch64-linux:
```
hadoop2                                                                  hadoop-2.10.2
hadoop_3_2                                                               hadoop-3.2.3
hadoop                                                                   hadoop-3.3.1
```

x86_64-linux:
```
hadoop2                                                                  hadoop-2.10.2
hadoop_3_2                                                               hadoop-3.2.3
hadoop                                                                   hadoop-3.3.3
```

It shows packages that aren't available for the platform, but this appears to be the default behavior.
