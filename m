From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nano:_5.5_=E2=86=92_5.6?=
Date: Thu, 25 Feb 2021 19:53:26 +0000
Message-ID: <114395.r598945088@nixpkgs.nixlore.dev>
In-Reply-To: <114395@nixpkgs.nixlore.dev>
References: <114395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114395#pullrequestreview-598945088
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114395#issuecomment-786158676)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114395]$ ./results/nano/bin/nano -h
Usage: nano [OPTIONS] [[+LINE[,COLUMN]] FILE]...

To place the cursor on a specific line of a file, put the line number with
a '+' before the filename.  The column number can be added after a comma.
When a filename is '-', nano reads data from standard input.

 Option         Long option             Meaning
 -A             --smarthome             Enable smart home key
[...]
```

Update looks good to me. UI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
