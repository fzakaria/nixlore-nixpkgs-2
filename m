From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: fix build error
Date: Sun, 16 May 2021 11:27:52 +0000
Message-ID: <123170.c841804189@nixpkgs.nixlore.dev>
In-Reply-To: <123170@nixpkgs.nixlore.dev>
References: <123170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123170#issuecomment-841804189
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the hash mismatch was reported in ofborg:

https://github.com/NixOS/nixpkgs/runs/2592650314

https://logs.nix.ci/?key=nixos/nixpkgs.123170&attempt_id=fbb98a43-85ac-4d7e-9213-0661c83ec32b

```
hash mismatch in fixed-output derivation '/nix/store/7ld542sh9jmpw5iqsgdcvryhwx4x80ck-fb89dd11f2a4a08b73c498869789e38677181a8d.patch':
  wanted: sha256:153lrvbj0qf8qxx3l01v3ln8g5qjmlapwp8h1k1iir3xx3lyy37k
  got:    sha256:07ifsis9jlc0jjp2d11f7hvw9kaxcbk0a57h2m4xsv1d7vzl9yfh
```
