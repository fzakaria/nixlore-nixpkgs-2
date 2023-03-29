From: "cag3dbadg3r" <cag3dbadg3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: shiboken6, pyside6
Date: Wed, 29 Mar 2023 09:38:01 +0000
Message-ID: <216510.c1488269523@nixpkgs.nixlore.dev>
In-Reply-To: <216510@nixpkgs.nixlore.dev>
References: <216510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216510#issuecomment-1488269523
X-GitHub-Login: cag3dbadg3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a real noob but i'm trying to install mtkclient with termux on an android device but it requires shiboken6 and pyside6. any help?

~/mtkclient $ pip install pyside6
ERROR: Could not find a version that satisfies the requirement pyside6 (from versions: none)
ERROR: No matching distribution found for pyside6
~/mtkclient $ pip install pyside
Collecting pyside
  Downloading PySide-1.2.4.tar.gz (9.3 MB)
     ━━━━━━━━━━━ 9.3/9.3 MB 876.5 kB/s eta 0:00:00
  Installing build dependencies ... done
  Getting requirements to build wheel ... error
  error: subprocess-exited-with-error

  × Getting requirements to build wheel did not run successfully.
  │ exit code: 1
  ╰─> [1 lines of output]
      only these python versions are supported: [(2, 6), (2, 7), (3, 2), (3, 3), (3, 4)]
      [end of output]

  note: This error originates from a subprocess, and is likely not a problem with pip.
error: subprocess-exited-with-error

× Getting requirements to build wheel did not run successfully.
│ exit code: 1
╰─> See above for output.

note: This error originates from a subprocess, and is likely not a problem with pip.
~/mtkclient $
