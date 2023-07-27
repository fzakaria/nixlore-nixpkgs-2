From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/busylight: init
Date: Thu, 27 Jul 2023 18:54:51 +0000
Message-ID: <245412.c1654247091@nixpkgs.nixlore.dev>
In-Reply-To: <245412@nixpkgs.nixlore.dev>
References: <245412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245412#issuecomment-1654247091
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback.  I've made most of the changes that you've suggested.

However, it appears that `pythonRelaxDepsHook` doesn't when:
```nix
pythonRelaxDeps = [
  "loguru"
  "hidapi"
  "typer"
];
```

I'm wondering if it has something to do with the use of `poetry.masonry`.
