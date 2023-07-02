From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: cleanup install layout, fix sysconfig paths
Date: Sun, 02 Jul 2023 14:36:52 +0000
Message-ID: <240301.c1616684097@nixpkgs.nixlore.dev>
In-Reply-To: <240301@nixpkgs.nixlore.dev>
References: <240301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240301#issuecomment-1616684097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the new, more standard, include dir path
```
 ➜ ls ./result/include/pypy3.9/
 abstract.h          cpyext_datetime.h        datetime.h      funcobject.h           marshal.h        pycapsule.h     pyport.h                   pystrtod.h       structseq.h
 boolobject.h        cpyext_descrobject.h     descrobject.h   genericaliasobject.h   memoryobject.h   pyconfig.h      pypy_decl.h                Python.h         sysmodule.h
 bytearrayobject.h   cpyext_genobject.h       dictobject.h    genobject.h            methodobject.h   pyerrors.h      pypy_macros.h              pythonrun.h      traceback.h
 bytesobject.h       cpyext_memoryobject.h    eval.h          graminit.h             missing.h        pyhash.h        pypy_marshal_decl.h        pythread.h       tupleobject.h
 ceval.h             cpyext_moduleobject.h    exports.h       import.h               modsupport.h     pylifecycle.h   pypy_structmember_decl.h   pytime.h         typeslots.h
 code.h              cpyext_object.h          fileobject.h    listobject.h           moduleobject.h   pymacro.h       pysignals.h                setobject.h      unicodeobject.h
 compile.h           cpyext_unicodeobject.h   floatobject.h   longintrepr.h          object.h         pymath.h        pystate.h                  sliceobject.h    warnings.h
 complexobject.h     cStringIO.h              frameobject.h   longobject.h           patchlevel.h     pymem.h         pystrhex.h                 structmember.h
```
