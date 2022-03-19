From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Sat, 19 Mar 2022 00:52:10 +0000
Message-ID: <153981.c1072907067@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#issuecomment-1072907067
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I thought that was an unrelated bug, which was a result of resolving the flake path.

I didn't have any issues running:

```
$ cd /run/opengl-driver
$ sudo nix run github:Enzime/nixpkgs/nixos-rebuild-flake-reexec#nixos-rebuild -- switch
```
