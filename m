From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keystone-engine: init at 0.9.2
Date: Mon, 01 Feb 2021 17:04:20 +0000
Message-ID: <111160.c771006675@nixpkgs.nixlore.dev>
In-Reply-To: <111160@nixpkgs.nixlore.dev>
References: <111160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111160#issuecomment-771006675
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check the source around this location for dynamic modules it wants to load. If it does you would need to patch this.
```pytb
  File "/nix/store/mh8cvjqly68k9q3h0kwvd26qqrrqbd33-python3.7-keystone-engine-0.9.2/lib/python3.7/site-packages/keystone/keystone.py", line 74, in <module>
    raise ImportError("ERROR: fail to load the dynamic library.")
```
