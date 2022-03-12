From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.3.1 -> 3.4.0
Date: Sat, 12 Mar 2022 21:02:06 +0000
Message-ID: <163886.c1065962175@nixpkgs.nixlore.dev>
In-Reply-To: <163886@nixpkgs.nixlore.dev>
References: <163886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163886#issuecomment-1065962175
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm seeing tests fail on aarch64-linux. ofborg shows:

```
The following tests FAILED:
        209 - exit_handlers.py (Failed)
```

and building it on my x86 machine using qemu-aarch64 shows:

```
The following tests FAILED:                                                            
        153 - noshebang.fish (Failed)                                                  
        171 - sigint.fish (Failed)                                                     
```

Do you know if there are any issues for this upstream?
