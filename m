From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Sun, 16 May 2021 15:06:01 +0000
Message-ID: <118360.c841829901@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-841829901
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no environment for wayland tests in nixos/tests

What do you mean by that? I thought you can just enter arbitrary config for the virtual machines, so surely you can configure the test VM to run Wayland?

If you mean something like this:
```nix
    imports = [
      ./common/x11.nix
    ];
```
You could add a file `./common/wayland.nix` with a minimalistic wayland config.
