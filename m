From: "michimussato" <michimussato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Mon, 02 Oct 2023 16:55:50 +0000
Message-ID: <258489.c1743398641@nixpkgs.nixlore.dev>
In-Reply-To: <258489@nixpkgs.nixlore.dev>
References: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489#issuecomment-1743398641
X-GitHub-Login: michimussato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah well, looks like it. Thanks @wegank for testing.
```console
[60862.829242] Out of memory: Killed process 85692 (cc1plus) total-vm:2596216kB, anon-rss:2054900kB, file-rss:0kB, shmem-rss:0kB, UID:30001 pgtables:5044kB oom_score_adj:0
```
I don't currently have more memory. I'll try to increase swap...
