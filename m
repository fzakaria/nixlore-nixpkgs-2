From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk 3 wxGTX 3.1 programs POEdit, Kicad, and QGIS fail assertion '(withWebKit -> (stdenv).isDarwin)'
Date: Thu, 24 Mar 2022 14:25:54 +0000
Message-ID: <165444.c1077686825@nixpkgs.nixlore.dev>
In-Reply-To: <165444@nixpkgs.nixlore.dev>
References: <165444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165444#issuecomment-1077686825
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this, will try to find some time tonight. Probably the safest thing is to remove this assertion, as it's wrong (or reverse it).
