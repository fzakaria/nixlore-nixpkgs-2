From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 01 Mar 2022 15:15:37 +0000
Message-ID: <161003.c1055552067@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1055552067
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the information is coming from the .desktop file? I thought only MIME types could be associated in a .desktop file, so all we need to do is figure out the UTI that correspond to those MIME types?

I'm not concerned with rewriting. If it gets too complex I support picking a different language.
