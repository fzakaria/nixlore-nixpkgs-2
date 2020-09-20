From: "cohomology" <cohomology@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get Harfbuzz-0.0.gir into gobject-introspection?
Date: Sun, 20 Sep 2020 19:48:44 +0000
Message-ID: <98341.c695828153@nixpkgs.nixlore.dev>
In-Reply-To: <98341@nixpkgs.nixlore.dev>
References: <98341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98341#issuecomment-695828153
X-GitHub-Login: cohomology
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks! I now got the `.gir` file. I don't get the Haskell `-gi` packages to compile yet, I always get these:
```
Could not load typelib for "HarfBuzz" version "0.0".
Error was: Typelib file for namespace 'HarfBuzz', version '0.0' not found (0)
CallStack (from HasCallStack):
  error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:106:44 in haskell-gi-0.24.4-7a9abc5ed7778c1fbd53fc5feba145d091eb1277388694e0adff61d138da1e62:Data.GI.CodeGen.LibGIRepository
```
but I guess this is no bug for nixpkgs ;-).
