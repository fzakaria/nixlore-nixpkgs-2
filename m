From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{xdis,uncompyle6}: bump to latest to support python 3.8.12
Date: Mon, 01 Nov 2021 10:27:36 +0000
Message-ID: <144059.c956115084@nixpkgs.nixlore.dev>
In-Reply-To: <144059@nixpkgs.nixlore.dev>
References: <144059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144059#issuecomment-956115084
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/x5s5b448m5s9i1hi8n4r24c2f0b0310y-python3.8-xdis-5.0.11/lib/python3.8/site-packages/xdis/op_imports.py:173: in get_opcode_module
    return op_imports[canonic_python_version[vers_str]]
E   KeyError: '3.8.12'
```

Wow, that is something...
