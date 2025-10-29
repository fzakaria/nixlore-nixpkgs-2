From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: giph: does not work with default ffmpeg
Date: Wed, 29 Oct 2025 14:56:04 +0000
Message-ID: <241333.c3462036465@nixpkgs.nixlore.dev>
In-Reply-To: <241333@nixpkgs.nixlore.dev>
References: <241333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241333#issuecomment-3462036465
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here with --select...

```
$ giph -vvv --select out.gif
...
[in#0 @ 0x342e7d40] Unknown input format: 'x11grab'
Error opening input file :0.0+3222,26.
Error opening input files: Invalid argument
...
[in#0 @ 0x2b29bc00] Error opening input: No such file or directory
Error opening input file /tmp/tmp.azCpgRCkSI/lossless.mp4.
Error opening input files: No such file or directory
```
