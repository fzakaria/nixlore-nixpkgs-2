From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: enable parallel building
Date: Tue, 22 Feb 2022 07:40:12 +0000
Message-ID: <150128.c1047507322@nixpkgs.nixlore.dev>
In-Reply-To: <150128@nixpkgs.nixlore.dev>
References: <150128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150128#issuecomment-1047507322
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.07.1:
```
>> Fatal error: Module CamlinternalLazy unavailable.
Fatal error: exception Misc.Fatal_error
make[4]: *** [Makefile:246: stdlib__stream.cmo] Error 2
```
I assume there are some underspecified dependencies in their make files.
