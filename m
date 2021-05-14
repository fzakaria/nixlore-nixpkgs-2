From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Fri, 14 May 2021 16:36:01 +0000
Message-ID: <95412.c841358199@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-841358199
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the package to be focused on gtk3 at least for now,
However when installed "mate-terminal" still can't load the module "appmenu-gtk-module" despite strace finding the shared libs.

Log from "strace mate-terminal > ~/mate-terminal.log 2>&1" attached. 
[mate-terminal.log](https://github.com/NixOS/nixpkgs/files/6480041/mate-terminal.log)
