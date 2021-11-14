From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.aiohue: 2.6.3 -> 3.0.1
Date: Sun, 14 Nov 2021 16:03:31 +0000
Message-ID: <145878.c968318433@nixpkgs.nixlore.dev>
In-Reply-To: <145878@nixpkgs.nixlore.dev>
References: <145878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145878#issuecomment-968318433
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks home-assistant:
```
       > ImportError while loading conftest '/build/source/tests/components/hue/conftest.py'.
       > tests/components/hue/conftest.py:6: in <module>
       >     from aiohue.groups import Groups
       > E   ModuleNotFoundError: No module named 'aiohue.groups'
```
