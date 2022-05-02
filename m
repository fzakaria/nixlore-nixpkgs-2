From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Mon, 02 May 2022 17:28:46 +0000
Message-ID: <118757.c1115152204@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-1115152204
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah indeed, I think I was still in an old shell session while trying it out.
Also I have 
``` nix
    pam.loginLimits = [{
      domain = "*";
      type = "soft";
      item = "nofile";
      value = "4096"; # four times the default; hopefully sufficient
    }];
```
which is sufficient for me.
