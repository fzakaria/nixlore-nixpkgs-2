From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk 3 wxGTX 3.1 programs POEdit, Kicad, and QGIS fail assertion '(withWebKit -> (stdenv).isDarwin)'
Date: Thu, 24 Mar 2022 14:28:44 +0000
Message-ID: <165444.c1077689752@nixpkgs.nixlore.dev>
In-Reply-To: <165444@nixpkgs.nixlore.dev>
References: <165444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165444#issuecomment-1077689752
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest that too -- unless I'm mistaken, wxgtk isn't even currently useful on darwin, where we need to be using `wxmac` instead: https://github.com/NixOS/nixpkgs/pull/150908
