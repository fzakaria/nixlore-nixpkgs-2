From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 07:10:29 +0000
Message-ID: <235802.c1594216057@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#issuecomment-1594216057
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot a checkphase. Would you please add `pythonImportsCheck` and `pytestCheckHook`?

Does this work on your end? I have been testing via a different incoming package which depends on this one, but if I specify:

```nix
  pythonImportsCheck = [
    "async-tkinter-loop"
  ];
```

I get:

> ModuleNotFoundError: No module named 'async-tkinter-loop'

Am I missing something here which somehow makes the other package find this just fine, but has this test fail?

Did do a thorough going-over for additional typos this time ;)
