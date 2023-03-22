From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkg for RealThunder's popular FreeCAD fork
Date: Wed, 22 Mar 2023 15:15:51 +0000
Message-ID: <222430.c1479759454@nixpkgs.nixlore.dev>
In-Reply-To: <222430@nixpkgs.nixlore.dev>
References: <222430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222430#issuecomment-1479759454
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I have to figure out how to add python modules to the derivation...   Then I'll squash it.
```
FreeCAD 0.20, Libs: 0.20RUnknown
© Juergen Riegel, Werner Mayer, Yorik van Havre and others 2001-2021
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.
FreeCAD wouldn't be possible without FreeCAD community.
  #####                 ####  ###   ####  
  #                    #      # #   #   # 
  #     ##  #### ####  #     #   #  #   # 
  ####  # # #  # #  #  #     #####  #   # 
  #     #   #### ####  #    #     # #   # 
  #     #   #    #     #    #     # #   #  ##  ##  ##
  #     #   #### ####   ### #     # ####   ##  ##  ##

During initialization the error "No module named 'pyparsing'" occurred in freecad.fc_cadquery
--------------------------------------------------------------------------------
Traceback (most recent call last):
  File "<string>", line 204, in InitApplications
  File "/nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/5qlllr6cq1ks79c01l51wkd99d77plml-freecad-realthunder-2023.01.31-edge/Ext/freecad/fc_cadquery/__init__.py", line 10, in <module>
    from .selectors import *
  File "/nix/store/5qlllr6cq1ks79c01l51wkd99d77plml-freecad-realthunder-2023.01.31-edge/Ext/freecad/fc_cadquery/selectors.py", line 24, in <module>
    from pyparsing import Literal,Word,nums,Optional,Combine,oneOf,\
ModuleNotFoundError: No module named 'pyparsing'
--------------------------------------------------------------------------------
```
