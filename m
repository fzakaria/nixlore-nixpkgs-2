From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wire desktop bump
Date: Wed, 02 Nov 2022 14:20:38 +0000
Message-ID: <196593.c1300511999@nixpkgs.nixlore.dev>
In-Reply-To: <196593@nixpkgs.nixlore.dev>
References: <196593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196593#issuecomment-1300511999
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke wire-desktop bootup for me. After the login screen, I see some progress bar progressing, and after like 15 seconds there's a "flash", and I see the login screen again.

The logs contain some info about the GPU process crashing:

```
❌  @wireapp/desktop/main [2022-11-02 13:13:37] GPU process crashed. Will reload the window.
```

I tried moving my `~/.config/Wire` out of the way to start fresh, logged in, same problem.
