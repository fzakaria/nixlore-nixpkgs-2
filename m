From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metasploit: msfvenom - Error: unloadable payload
Date: Thu, 21 Sep 2023 11:55:42 +0000
Message-ID: <256419.c1729422019@nixpkgs.nixlore.dev>
In-Reply-To: <256419@nixpkgs.nixlore.dev>
References: <256419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256419#issuecomment-1729422019
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the given command I get:

```bash
[nix-shell:~]$ msfvenom -p windows/x64/meterpreter/reverse_tcp LHOST=192.168.1.1 -LPORT=4444 -f exe -o test.exe
Error: unloadable payload: windows/x64/meterpreter/reverse_tcp
```

Looks like a permission error at first glance.
