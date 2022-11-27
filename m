From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add jupyterlab as tool
Date: Sun, 27 Nov 2022 16:56:18 +0000
Message-ID: <170747.c1328294203@nixpkgs.nixlore.dev>
In-Reply-To: <170747@nixpkgs.nixlore.dev>
References: <170747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170747#issuecomment-1328294203
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I cannot install jupyter kernels using jupyter command line and user home directory for storage, then I guess you can file an issue to `jupyter`, as this is standard usage of the jupyter tool in the wild.

(Similar how it is a standard usage of `python` to create local virtual environments - in fact they work seamlessly)

In nix you have (at least) two kind of derivations:
1. software packages/libraries
2. tools/applications

Obviously python3packages.jupyter is the first, while I am looking for using jupyter as an official tool/app.
The difference is NOT about functionality (like being able to install extensions into the home directory), but about how it is indended to be used (namely as a standalone tool in my case, and not as a python library which I import in my python project).
