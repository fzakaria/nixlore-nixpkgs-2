From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.17.1 -> 4.18.0
Date: Sun, 09 Oct 2022 06:29:58 +0000
Message-ID: <193474.c1272468081@nixpkgs.nixlore.dev>
In-Reply-To: <193474@nixpkgs.nixlore.dev>
References: <193474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193474#issuecomment-1272468081
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are:
```
checking for mkfifoat... no
configure: error: function required by rpm
```

That's clearly new requirement by the package, sounds very much like an upstream issue.
