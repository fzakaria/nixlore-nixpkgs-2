From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffuse: 0.7.5 -> 0.7.7
Date: Mon, 24 Oct 2022 13:31:52 +0000
Message-ID: <197533.r1153147866@nixpkgs.nixlore.dev>
In-Reply-To: <197533@nixpkgs.nixlore.dev>
References: <197533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197533#pullrequestreview-1153147866
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It fails to run with
```txt
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```

This seems to work as a fix:
- remove `gobject-introspection` from `buildInputs`
- add `gtk3` to `buildInputs`

Should I make a new PR?
