From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linbox: fatal error: CL/cl.h: No such file or directory
Date: Sat, 27 Feb 2021 22:27:07 +0000
Message-ID: <114471.c787197305@nixpkgs.nixlore.dev>
In-Reply-To: <114471@nixpkgs.nixlore.dev>
References: <114471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114471#issuecomment-787197305
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that it occurs if sandbox is disabled and `/opt/AMDAPP/CL/cl.h`, `/usr/include/CL/cl.h` or `/usr/local/include/CL/cl.h` exists.
