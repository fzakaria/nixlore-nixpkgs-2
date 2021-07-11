From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.5.1 -> 1.6
Date: Sun, 11 Jul 2021 16:24:30 +0000
Message-ID: <129897.c877827957@nixpkgs.nixlore.dev>
In-Reply-To: <129897@nixpkgs.nixlore.dev>
References: <129897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129897#issuecomment-877827957
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works if you launch with geeqie --disable-clutter

On July 11, 2021 12:31:44 AM PDT, Markus Hauck ***@***.***> wrote:
>Hmm I get:
>
>```
>(geeqie:3392377): Gdk-ERROR **: 09:30:19.051: The program 'geeqie'
>received an X Window System error.
>This probably reflects a bug in the program.
>The error was 'BadValue (integer parameter out of range for
>operation)'.
>(Details: serial 184 error_code 2 request_code 151 (GLX) minor_code 24)
>  (Note to programmers: normally, X errors are reported asynchronously;
>   that is, you will receive the error a while after causing it.
>   To debug your program, run it with the GDK_SYNCHRONIZE environment
>   variable to change this behavior. You can then get a meaningful
>backtrace from your debugger if you break on the gdk_x_error()
>function.)
>Trace/breakpoint trap (core dumped)
>```
>
>When trying to start `geeqie`... Does it work for you?
>
>-- 
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/129897#issuecomment-877755247
