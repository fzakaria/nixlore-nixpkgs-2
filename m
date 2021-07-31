From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: 1.1.3 -> 1.3.1 and make usable
Date: Sat, 31 Jul 2021 18:29:58 +0000
Message-ID: <132231.c890387212@nixpkgs.nixlore.dev>
In-Reply-To: <132231@nixpkgs.nixlore.dev>
References: <132231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132231#issuecomment-890387212
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works!

```
[nix-shell:~/.cache/nixpkgs-review/pr-132231-4]$ udocker run alpine
Info: creating repo: /home/siraben/.udocker
Info: udocker command line interface 1.3.1
Info: searching for udockertools 1.2.8
Info: installing udockertools 1.2.8
Info: installation of udockertools successful 
Info: downloading layer sha256:5843afab387455b37944e709ee8c78d7520df80f8d01cf7f861aae63beeddb6b
Info: downloading layer sha256:a3ed95caeb02ffe68cdd9fd84406680ae93d633cb16422d00e8a7c22955b46d4
  
 ****************************************************************************** 
 *                                                                            * 
 *               STARTING 77057685-3889-3006-924e-fe9f4fa29e22                * 
 *                                                                            * 
 ****************************************************************************** 
 executing: sh
77057685#
```
