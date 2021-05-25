From: "packetizeme" <packetizeme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmap: 7.80 -> 7.91
Date: Tue, 25 May 2021 17:08:45 +0000
Message-ID: <118158.c848056707@nixpkgs.nixlore.dev>
In-Reply-To: <118158@nixpkgs.nixlore.dev>
References: <118158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118158#issuecomment-848056707
X-GitHub-Login: packetizeme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worth noting that nmap 7.80 is currently broken on MacOS:
```
Starting Nmap 7.80 ( https://nmap.org ) at 2021-05-25 10:00 PDT
Assertion failed: (res > 7), function nsock_library_initialize, file nsock_pool.c, line 307.
```

This is fixed in 7.91 per https://github.com/nmap/nmap/issues/2081
