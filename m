From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 17:03:05 +0000
Message-ID: <98634.c698469574@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-698469574
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KiCad uses/requires a specially patched version of wxWidgets, which currently is at 3.0.4. KiCad themselves maintain a fork of wxWidgets with all patches required at https://gitlab.com/kicad/code/wxWidgets

as i understand it, kicad is (at least in linux) expected to work with upstream wxWidgets
and it indeed works with 3.0, 3.1.3, 3.1.4
(with the caveat of kicad issue 4431 which isn't resolved by using wxPython 4.1 and wxWidgets 3.1.4)
