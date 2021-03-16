From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-task do not creates expected `task` executable
Date: Tue, 16 Mar 2021 21:54:23 +0000
Message-ID: <116555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116555
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, I recently tried to install `go-task` package. 

The website and all the documentation refers to the executable as `task`, but I noticed that the Nix package has a `postInstall` command that changes the name to `go-task`:

https://github.com/NixOS/nixpkgs/blob/266dc8c3d052f549826ba246d06787a219533b8f/pkgs/development/tools/go-task/default.nix#L24-L26

This behaviour is unexpected. In my case, I was expecting the Nix installed executable to be used while I was using another one due to this inconsistency (to the project documentation).

I was wondering what is the reason for this behaviour and if it was possible to change it to the documented value of `task`. Happy to submit a PR if the change is accepted.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116555
