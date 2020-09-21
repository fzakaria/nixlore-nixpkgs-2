From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 14:31:01 +0000
Message-ID: <98316.c696154181@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-696154181
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gjs` fails its test suite too:

```
builder for '/nix/store/r59h69hsikzp50jbhikhpc7gbw71p0zb-gjs-1.66.0.drv' failed with exit code 1; last 10 log lines:
  ** Message: 14:29:13.765: Temp profiler file not deleted
  **
  This is an exception 42

  (/build/gjs-1.66.0/build/test/gjs-tests:1840): Gjs-CRITICAL **: 14:29:14.285: Error writing coverage data: Error when getting information for file descriptor: Numerical result out of range

  (test program exited with status code -5)
  -------
```
