From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Fri, 02 Apr 2021 18:00:12 +0000
Message-ID: <114974.c812642781@nixpkgs.nixlore.dev>
In-Reply-To: <114974@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#issuecomment-812642781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be used as a temporary work around because I do not want to touch the darwin stdenv where libunwind is defined https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/default.nix#L270.
