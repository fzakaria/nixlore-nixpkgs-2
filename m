From: "a99984b1799" <a99984b1799@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Tue, 18 Apr 2023 09:01:30 +0000
Message-ID: <226671.c1512721778@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1512721778
X-GitHub-Login: a99984b1799
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurred for me when I tried to run Davinci Resolve via `nix run --impure` or `nix shell --impure`, but not when I installed it via my host configuration. This + the line
```
/nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
```
Makes me wonder if this issue is related to how environment variables are managed.
