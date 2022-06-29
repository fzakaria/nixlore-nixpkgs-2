From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser needs the library tldextract in order for qute-pass to work
Date: Wed, 29 Jun 2022 19:31:06 +0000
Message-ID: <179361.c1170404513@nixpkgs.nixlore.dev>
In-Reply-To: <179361@nixpkgs.nixlore.dev>
References: <179361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179361#issuecomment-1170404513
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow it doesn't have access to tldextract, in that case. Here's the full error from qutebrowser's `:process`:
```
Info
Command	
/home/jon/.local/share/qutebrowser/userscripts/qute-pass
Status	Userscript exited with status 1.
Standard output
No output.
Standard error
Traceback (most recent call last):
  File "/home/jon/.local/share/qutebrowser/userscripts/qute-pass", line 62, in <module>
    import tldextract
ModuleNotFoundError: No module named 'tldextract'
```
I'm installing qutebrowser via home-manager, and it follows the nixos unstabale channel.
