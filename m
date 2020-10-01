From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 01 Oct 2020 18:10:40 +0000
Message-ID: <98634.c702308835@nixpkgs.nixlore.dev>
In-Reply-To: <98634@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#issuecomment-702308835
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this change on its own only increases the chance of kicad not building
it'll catch a wxwidgets - wxpython mismatch at compile time
but that mismatch doesn't make kicad entirely unusable (at least for my use case)
while blocking compilation on it does...

do i understand it correctly the goal of this change is to make it easier to use `wxwidgets-kicad-macos`?
if so, i think it's probably best to add this change to #98538, which is where you want to use it?
