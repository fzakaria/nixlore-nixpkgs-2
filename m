From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: 0.1.2 -> 0.2.0
Date: Fri, 11 Aug 2023 10:44:55 +0000
Message-ID: <248020.r1573410050@nixpkgs.nixlore.dev>
In-Reply-To: <248020@nixpkgs.nixlore.dev>
References: <248020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248020#pullrequestreview-1573410050
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should also add:
```nix
  meta = with lib; {
    # ...
    mainProgram = "expidus-file-manager";
  };
```

---

I don't know what *exactly* I did to cause it, but I got it to crash by pressing the close button after configuring it & playing around abit. Not a packaging bug, but maybe interesting to you.

```
[FATAL:flutter/fml/thread_local.cc(32)] Check failed: false. pthread_setspecific failed (22): Invalid argument
Aborted (Speicherabzug geschrieben)
```

Otherwise LGTM.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/3d14ed72-06e5-419d-898c-72fc780a5269)
