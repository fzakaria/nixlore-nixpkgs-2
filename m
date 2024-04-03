From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metasploit: msfvenom - Error: unloadable payload
Date: Wed, 03 Apr 2024 15:54:56 +0000
Message-ID: <256419.c2034992299@nixpkgs.nixlore.dev>
In-Reply-To: <256419@nixpkgs.nixlore.dev>
References: <256419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256419#issuecomment-2034992299
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on `unstable`:
```bash
$ msfconsole -v
Framework Version: 6.4.0-dev
]$ msfvenom --list payloads

Framework Payloads (1465 total) [--payload <value>]
===================================================

    Name                                                               Description
    ----                                                               -----------
    aix/ppc/shell_bind_tcp                                             Listen for a connection and spawn a command shell
[...]
```
Not sure why both totals are identical in your case and different to the one I get for 6.4.0.
