From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sun, 22 Aug 2021 13:44:07 +0000
Message-ID: <131618.c903271322@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-903271322
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `203` exit code we are seeing there means:
```
       ├──────────┼──────────────────────────────┼────────────────────────────────────────────────┤
       │203       │ EXIT_EXEC                    │ The actual process execution failed            │
       │          │                              │ (specifically, the execve(2) system call).     │
       │          │                              │ Most likely this is caused by a missing or     │
       │          │                              │ non-accessible executable file.                │
       ├──────────┼──────────────────────────────┼────────────────────────────────────────────────┤
```
