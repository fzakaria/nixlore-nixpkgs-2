From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: fix lua paths
Date: Wed, 10 Feb 2021 20:47:51 +0000
Message-ID: <108511.c777024825@nixpkgs.nixlore.dev>
In-Reply-To: <108511@nixpkgs.nixlore.dev>
References: <108511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108511#issuecomment-777024825
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just added a commit which includes the line
```nix
assert luaSupport -> lua5 != null;
```
in the apache package. This just makes the error message clearer when somebody forgets to set the `lua5` attribute.
