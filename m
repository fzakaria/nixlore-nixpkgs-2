From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Tue, 26 Oct 2021 15:35:44 +0000
Message-ID: <141684.c952061886@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-952061886
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is https://gist.github.com/mohe2015/c6576c3dee2a04c07e2f5b4020c38fba as the diff between 9.0 tarball and 9.0 git supposed to tell me?

Edit: nicer diff
`diff --color git.disasm staging.disasm`
```diff
2c2
< ../coreutils-git/bin/coreutils:     file format elf64-x86-64
---
> ../coreutils-staging-next/bin/coreutils:     file format elf64-x86-64
56414c56414
<   4420c6:     lea    0x10e5ce(%rip),%rax        # 55069b <__PRETTY_FUNCTION__.0+0x8fb>
---
>   4420c6:     lea    0x10e5ca(%rip),%rax        # 550697 <__PRETTY_FUNCTION__.0+0x8f7>
56418c56418
<   4420dc:     lea    0x10e5c7(%rip),%rax        # 5506aa <__PRETTY_FUNCTION__.0+0x90a>
---
>   4420dc:     lea    0x10e5c3(%rip),%rax        # 5506a6 <__PRETTY_FUNCTION__.0+0x906>
65091c65091
<   44a85b:     lea    0x105e39(%rip),%r9        # 55069b <__PRETTY_FUNCTION__.0+0x8fb>
---
>   44a85b:     lea    0x105e35(%rip),%r9        # 550697 <__PRETTY_FUNCTION__.0+0x8f7>
72397c72397
<   451ebb:     lea    0xfe7e8(%rip),%r8        # 5506aa <__PRETTY_FUNCTION__.0+0x90a>
---
>   451ebb:     lea    0xfe7e4(%rip),%r8        # 5506a6 <__PRETTY_FUNCTION__.0+0x906>
86910c86910
<   460647:     lea    0xf005c(%rip),%r8        # 5506aa <__PRETTY_FUNCTION__.0+0x90a>
---
>   460647:     lea    0xf0058(%rip),%r8        # 5506a6 <__PRETTY_FUNCTION__.0+0x906>
135476c135476
<   49250c:     lea    0xbe180(%rip),%r13        # 550693 <__PRETTY_FUNCTION__.0+0x8f3>
---
>   49250c:     lea    0xd76e2(%rip),%r13        # 569bf5 <multipliers.7+0x12dd>
135544c135544
<   492634:     lea    0xbe058(%rip),%r13        # 550693 <__PRETTY_FUNCTION__.0+0x8f3>
---
>   492634:     lea    0xd75ba(%rip),%r13        # 569bf5 <multipliers.7+0x12dd>
135620c135620
<   492782:     lea    0xd746c(%rip),%rsi        # 569bf5 <multipliers.7+0x12dd>
---
>   492782:     lea    0xd7474(%rip),%rsi        # 569bfd <multipliers.7+0x12e5>
136009c136009
<   492e07:     lea    0xd6e19(%rip),%rdx        # 569c27 <multipliers.7+0x130f>
---
>   492e07:     lea    0xd6e21(%rip),%rdx        # 569c2f <multipliers.7+0x1317>
136038c136038
<   492e8d:     lea    0xd6d84(%rip),%r8        # 569c18 <multipliers.7+0x1300>
---
>   492e8d:     lea    0xd6d8c(%rip),%r8        # 569c20 <multipliers.7+0x1308>
136071c136071
<   492f3b:     lea    0xd6ccd(%rip),%rdi        # 569c0f <multipliers.7+0x12f7>
---
>   492f3b:     lea    0xd6cd5(%rip),%rdi        # 569c17 <multipliers.7+0x12ff>
136103c136103
<   492fdc:     lea    0xd6c4a(%rip),%rsi        # 569c2d <multipliers.7+0x1315>
---
>   492fdc:     lea    0xd6c52(%rip),%rsi        # 569c35 <multipliers.7+0x131d>
143147c143147
<   49a543:     lea    0xb6160(%rip),%r8        # 5506aa <__PRETTY_FUNCTION__.0+0x90a>
---
>   49a543:     lea    0xb615c(%rip),%r8        # 5506a6 <__PRETTY_FUNCTION__.0+0x906>
```
