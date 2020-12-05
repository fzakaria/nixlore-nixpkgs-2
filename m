From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 1.23.0 -> 1.23.1
Date: Sat, 05 Dec 2020 18:49:38 +0000
Message-ID: <105850.c739333875@nixpkgs.nixlore.dev>
In-Reply-To: <105850@nixpkgs.nixlore.dev>
References: <105850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105850#issuecomment-739333875
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd's pkgconfig has changed in https://github.com/systemd/systemd/commit/6e65df89c348242dbd10036abc7dd5e8181cf733, which was part of https://github.com/systemd/systemd/pull/17009. If I read https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/ and pick

> If you are defining a path inside your project’s pkg-config file, always make sure you’re using a relative path!

out of this… Should we open an upstream issue?
