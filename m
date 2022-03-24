From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk 3 wxGTX 3.1 programs POEdit, Kicad, and QGIS fail assertion '(withWebKit -> (stdenv).isDarwin)'
Date: Thu, 24 Mar 2022 15:03:20 +0000
Message-ID: <165444.c1077728379@nixpkgs.nixlore.dev>
In-Reply-To: <165444@nixpkgs.nixlore.dev>
References: <165444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165444#issuecomment-1077728379
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure wxmac is the way to go. wxmac is just another way of building wxwidgets 3.0, and sometimes people need 3.1. The reason why I started touching wxwidgets is because I want to build espanso 2.1 on darwin -- and it ships with its own copy of wxwidgets 3.1.5.
