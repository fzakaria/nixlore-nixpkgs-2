From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pithos: add gdk-pixbuf2.0 dependency, update maintainers
Date: Thu, 23 Feb 2023 07:52:25 +0000
Message-ID: <217273.c1441326313@nixpkgs.nixlore.dev>
In-Reply-To: <217273@nixpkgs.nixlore.dev>
References: <217273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217273#issuecomment-1441326313
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, probably you also need to add yourself to `maintainers/maintainer-list.nix` file ([as a separate commit](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) `maintainers: add zaporter`, just push the commit in this PR) .

Why adding `rubyPackages.gdk_pixbuf2` to a python application? Did you try just adding `gdk-pixbuf`?
