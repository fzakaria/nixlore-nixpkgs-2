From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] Network manager applet crashes on login
Date: Fri, 16 Oct 2020 11:00:34 +0000
Message-ID: <99197.c709977670@nixpkgs.nixlore.dev>
In-Reply-To: <99197@nixpkgs.nixlore.dev>
References: <99197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99197#issuecomment-709977670
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see this with i3 and nm-applet. I use `nixos-unstable`. And the same is reported by `parcellite` application:
```
Oct 16 08:18:05 steelpick .parcellite-wra[1652]: GdkWindow 0x120001c unexpectedly destroyed
Oct 16 08:18:05 steelpick xsession[1652]: The program 'parcellite' received an X Window System error.
Oct 16 08:18:05 steelpick xsession[1652]: This probably reflects a bug in the program.
Oct 16 08:18:05 steelpick xsession[1652]: The error was 'RenderBadPicture (invalid Picture parameter)'.
Oct 16 08:18:05 steelpick xsession[1652]:   (Details: serial 299 error_code 143 request_code 139 minor_code 7)
Oct 16 08:18:05 steelpick xsession[1652]:   (Note to programmers: normally, X errors are reported asynchronously;
Oct 16 08:18:05 steelpick xsession[1652]:    that is, you will receive the error a while after causing it.
Oct 16 08:18:05 steelpick xsession[1652]:    To debug your program, run it with the --sync command line
Oct 16 08:18:05 steelpick xsession[1652]:    option to change this behavior. You can then get a meaningful
Oct 16 08:18:05 steelpick xsession[1652]:    backtrace from your debugger if you break on the gdk_x_error() function.)
```

If needed, I can try to get the backtrace.
