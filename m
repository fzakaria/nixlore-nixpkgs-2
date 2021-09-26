From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gobject-introspection fails to crossbuild: tests failing
Date: Sun, 26 Sep 2021 13:42:29 +0000
Message-ID: <139442.c927308876@nixpkgs.nixlore.dev>
In-Reply-To: <139442@nixpkgs.nixlore.dev>
References: <139442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139442#issuecomment-927308876
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi May be. In fact I tried to disable test altogether for entire package. I tried like this:
`let
  gobject-introspection = pkgs.gobject-introspection.override {
    doCheck = false;
  };
in`
But it don't work. Any ideas how to overcome this?
