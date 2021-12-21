From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Tue, 21 Dec 2021 06:09:04 +0000
Message-ID: <136402.c998500826@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-998500826
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following error when trying to use mesa opencl:
```
<built-in>:1:10: fatal error: 'clc/clc.h' file not found
```
Tried to add libclc to the system environment and to opengl.extraPackages - neither worked. Any idea how to fix it?
