From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codelite: init at 17.3.0
Date: Sun, 09 Jul 2023 14:47:25 +0000
Message-ID: <239290.c1627736251@nixpkgs.nixlore.dev>
In-Reply-To: <239290@nixpkgs.nixlore.dev>
References: <239290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239290#issuecomment-1627736251
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably some hard code paths should be fixed. I am able to build a simple Hello C++ project, after explicitly setting the paths to tools like g++, gcc, make, etc. But running the project fails with
```
There was an error creating the child process for this terminal
Failed to execute child process “/bin/bash”: Failed to execve: No such file or directory
```
