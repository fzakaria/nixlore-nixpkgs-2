From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-glacier-cmd-interface: remove package
Date: Fri, 30 Oct 2020 16:17:36 +0000
Message-ID: <102163.c719649669@nixpkgs.nixlore.dev>
In-Reply-To: <102163@nixpkgs.nixlore.dev>
References: <102163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102163#issuecomment-719649669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for removal of top-level attrs, we usually add an entry to `pkgs/top-level/aliases.nix` which will thrown error.

I think we should say something like:
> amazon-glacier-cmd-interface has been removed due to it being unmaintained

Which is true, if it was python3, we wouldn't be doing this.

cc @jtojnar
