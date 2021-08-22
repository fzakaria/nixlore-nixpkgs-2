From: "kennyballou" <kennyballou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pympress|python-gi missing GLIBC
Date: Sun, 22 Aug 2021 22:27:48 +0000
Message-ID: <115576.c903339562@nixpkgs.nixlore.dev>
In-Reply-To: <115576@nixpkgs.nixlore.dev>
References: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576#issuecomment-903339562
X-GitHub-Login: kennyballou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm receiving a different error with version `1.6.3`:

```

ERROR: Gobject Introspections and/or pycairo module is missing, make sure Gtk, pygobject and pycairo are installed on your system.

Try your operating system’s package manager, or try running: pip install pygobject pycairo
pip will then download and compile pygobject and pycairo, for which you need the Gtk and cairo headers (or development packages).

For instructions, refer to https://github.com/Cimbali/pympress/blob/master/README.md#dependencies
If using a virtualenv or anaconda, you can also try allowing system site packages.

```

The same result was given after installing the updated `pympress` (`nix-channel --update && nix-env --upgrade`) and after trying `nix-shell -p pympress` (`nix-shell --pure -p pympress` caused even more issues, but that's likely inability to connect to X).

I'm fine closing this out if it's working for others; I'm no stranger to my setup being the cause of issues than the package itself.
