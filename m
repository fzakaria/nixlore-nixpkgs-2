From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Sat, 24 Dec 2022 14:51:21 +0000
Message-ID: <158968.c1364540960@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1364540960
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just bumped into something where I could use this.

If you yourself have a derivation where you want to make the source overridable, a workaround is to use `src = (lib.makeOverridable fetchgit) { ... };`.
