From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Mon, 15 Jun 2020 22:48:01 +0000
Message-ID: <90267.c644428310@nixpkgs.nixlore.dev>
In-Reply-To: <90267@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-644428310
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, @Mic92 did I oversee something, or is the `wrapProgram` the only approach possible here?

In that case, I'd go with that (and add a `withGui` option and pass `--without-gui` conditionally, as suggested in https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-643720856).
