From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 3.7.0 -> 3.7.3
Date: Mon, 06 Sep 2021 12:33:09 +0000
Message-ID: <136871.r747173470@nixpkgs.nixlore.dev>
In-Reply-To: <136871@nixpkgs.nixlore.dev>
References: <136871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136871#pullrequestreview-747173470
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/136871#issuecomment-913613142)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...w/pr-136871]$ ./results/go-task/bin/go-task -h
Usage: task [-ilfwvsd] [--init] [--list] [--force] [--watch] [--verbose] [--silent] [--dir] [--taskfile] [--dry] [--summary] [task...]

Runs the specified task(s). Falls back to the "default" task if no task name
was specified, or lists all tasks if an unknown task name was specified.
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
