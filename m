From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: `update.py add` doesn't add the plugins to `generated.nix`
Date: Wed, 06 Sep 2023 21:40:27 +0000
Message-ID: <232078.c1709166266@nixpkgs.nixlore.dev>
In-Reply-To: <232078@nixpkgs.nixlore.dev>
References: <232078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232078#issuecomment-1709166266
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pain for many contributors, including myself. Sorry for that. 
I've met many problems running the different updaters and would really like to be able to add plugins without updating all of them. I'd started something for vim. fixing cache bugs along with it but it got out of hands and haven't touched this in last 4 months.

I was thinking of using pytreesitter to parse the AST, check if a node exists and if the update fails, you could just copy/paste the content of the old node ? Ofc you could also sed/grep stuff but nothing I can think of looks like a clear win.
