From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: do not propagate flake8
Date: Wed, 27 Jan 2021 18:48:57 +0000
Message-ID: <109501.rc565551114@nixpkgs.nixlore.dev>
In-Reply-To: <109501.patch.4d2f81c456e6@nixpkgs.nixlore.dev>
References: <109501@nixpkgs.nixlore.dev> <109501.patch.4d2f81c456e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109501#discussion_r565551114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -2,7 +2,8 @@
>    psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
>    qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
>    spyder-kernels, qtpy, pyzmq, chardet, qdarkstyle, watchdog, python-language-server
> -, pyqtwebengine, atomicwrites, pyxdg, diff-match-patch, three-merge, pyls-black, pyls-spyder
> +, pyqtwebengine, atomicwrites, pyxdg, diff-match-patch, three-merge, pyls-black,
> +pyls-spyder, flake8
>  }:

```suggestion
, pyqtwebengine, atomicwrites, pyxdg, diff-match-patch, three-merge, pyls-black
, pyls-spyder, flake8
}:
```
