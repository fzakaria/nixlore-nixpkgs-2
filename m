From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surge-XT: unstable-2021-12-11 -> 1.0.1
Date: Sun, 30 Jan 2022 12:33:35 +0000
Message-ID: <154044.c1025133965@nixpkgs.nixlore.dev>
In-Reply-To: <154044@nixpkgs.nixlore.dev>
References: <154044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154044#issuecomment-1025133965
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should prolly bump `juce-lv2` to the latest commit on lv2 branch ([lv2-porting-project/JUCE@000e15a](https://github.com/lv2-porting-project/JUCE/commit/000e15a1e108101a68aa068b5c621a0d5b58f4d6)) as well.

Building with that commit gives me the following error when I try to run the LV2:
```
The program 'jalv.gtk' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadWindow (invalid Window parameter)'.
  (Details: serial 54 error_code 3 request_code 20 minor_code 0)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the --sync command line
   option to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
```

Both Ardour and jalv.gtk do this.
Elaborate testing at https://github.com/lv2-porting-project/JUCE/issues/18
