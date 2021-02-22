From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 6.1.0 -> 6.2.0
Date: Mon, 22 Feb 2021 08:47:34 +0000
Message-ID: <113974.r595118263@nixpkgs.nixlore.dev>
In-Reply-To: <113974@nixpkgs.nixlore.dev>
References: <113974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113974#pullrequestreview-595118263
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113974#issuecomment-783202179)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113974]$ ./results/octave/bin/octave
octave: X11 DISPLAY environment variable not set
octave: disabling GUI features
GNU Octave, version 6.2.0
Copyright (C) 2021 The Octave Project Developers.
This is free software; see the source code for copying conditions.
There is ABSOLUTELY NO WARRANTY; not even for MERCHANTABILITY or
FITNESS FOR A PARTICULAR PURPOSE.  For details, type 'warranty'.

Octave was configured for "x86_64-pc-linux-gnu".

Additional information about Octave is available at https://www.octave.org.

Please contribute if you find this software useful.
For more information, visit https://www.octave.org/get-involved.html

Read https://www.octave.org/bugs.html to learn how to submit bug reports.
For information about changes from previous versions, type 'news'.

octave:1> 1-5
ans = -4    
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
