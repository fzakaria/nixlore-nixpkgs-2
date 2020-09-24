From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 13:47:21 +0000
Message-ID: <98634.c698355074@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-698355074
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh and we should probably be using `wxGTK30-gtk3`/`wxGTK31-gtk3`...

KiCad uses/requires a specially patched version of wxWidgets, which currently is  at 3.0.4. KiCad themselves maintain a fork of wxWidgets with all patches required at https://gitlab.com/kicad/code/wxWidgets

I don't know, if newer wxWidget/KiCad versions require patches too, but I've not successfully built KiCad yet with something other than that wxWidgets version. (I don't know why you'd use a toolkit just to require platform-specific changes, nor I am sure I want to know ;))
