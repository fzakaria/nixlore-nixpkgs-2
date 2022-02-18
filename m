From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail generating invalid script when Fish is in use
Date: Fri, 18 Feb 2022 00:25:24 +0000
Message-ID: <160389.c1043671611@nixpkgs.nixlore.dev>
In-Reply-To: <160389@nixpkgs.nixlore.dev>
References: <160389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160389#issuecomment-1043671611
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you running the produced executable?
> 
> I remember reading a while ago that the shell does not handle shebangs but rather the kernel (https://natanyellin.com/posts/shebang-python-bad-interpreter-m/#fn:1). So .... from the produced error messages, why is fish interpreting the file? Shouldnt the interpreter (in this case bash) be responsible for that?
> 
> In either case, how are calling executable? Eg are you doing `./result/bin/discord` or `source ./result/bin/discord` (or fish equivalent)? I dont think you should run the latter as that would cause fish to interpret the file instead of the specified bash shebang.
> 
> Also, what happens if you start it from bash and set `SHELL=/run/current-system/sw/bin/bash`?

I'm fully installing it, so it's properly installed on the system. I was able to get the script out by doing `cat (which Discord)`. 

And I agree, the shebang should be working but in this case I have no idea why it's not. I'm running it like I would any other program that's installed though - Either with the `.desktop` file from my DE, or via typing `Discord` in my terminal. I have fish as my default terminal.

I'll test the last bit in a moment
