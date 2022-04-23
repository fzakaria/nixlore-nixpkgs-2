From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 02:34:28 +0000
Message-ID: <169447.c1107302801@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107302801
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work for me:
```
[nix-shell:~/.cache/nixpkgs-review/pr-169447]$ ./results/peazip/bin/peazip 
[FORMS.PP] ExceptionOccurred 
  Sender=EAccessViolation
  Exception=Access violation
  Stack trace:
  $0000000000742CA3
  $0000000000721AF9
  $00000000008A6FAD
  $00000000008A698D
  $00000000008A2AC3
  $00000000007AFAB1
  $00000000007AF9CB
  $000000000044880A
  $0000000000447680
[FORMS.PP] ExceptionOccurred 
```
