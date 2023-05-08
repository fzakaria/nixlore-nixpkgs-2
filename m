From: "joergdw" <joergdw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnss_sss.so.2` where needed.
Date: Mon, 08 May 2023 14:30:42 +0000
Message-ID: <230110.c1538460622@nixpkgs.nixlore.dev>
In-Reply-To: <230110@nixpkgs.nixlore.dev>
References: <230110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230110#issuecomment-1538460622
X-GitHub-Login: joergdw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Thank you for looking into the issue. However closing this ticket was too fast: `nscd` has been already available:
```
% whoami
whoami: cannot find name for user ID <my-user-id>
1 % which nscd
/nix/store/qvaj0419bgnldvnqy4dylfrq34khhfxr-glibc-2.37-8-bin/bin/nscd
```
Please re-open the ticket.
