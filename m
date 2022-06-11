From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.lvmrun: mark as broken
Date: Sat, 11 Jun 2022 18:25:21 +0000
Message-ID: <177276.c1152976930@nixpkgs.nixlore.dev>
In-Reply-To: <177276@nixpkgs.nixlore.dev>
References: <177276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177276#issuecomment-1152976930
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can apply the fix proposed upstream. Or can add a `-fcommon` workaround. When I sent the patch upstream over email I got the following:

```
The use of lvmrun is not supported anymore due to 64 bit issues. We have been working on a replacement in Helium
where we use llvm instead. This is ongoing work, and although you can run programs
we still have quite a bit of maintenance to do before it works as  a product but you can play with it
if get it from https://github.com/Helium4Haskell.

We are mostly working in codegen-llvm-typed right now.
```

I thought of removing it in `nixpkgs` as effectively abandoned.
