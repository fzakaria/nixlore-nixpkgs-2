From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.9.1 -> 14.0.0
Date: Thu, 10 Aug 2023 07:15:51 +0000
Message-ID: <248261.c1672686287@nixpkgs.nixlore.dev>
In-Reply-To: <248261@nixpkgs.nixlore.dev>
References: <248261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248261#issuecomment-1672686287
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to bump java here?

[nix-shell:~/.cache/nixpkgs-review/pr-248261]$ mediathek
Picked up _JAVA_OPTIONS:  -Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel
Error: LinkageError occurred while loading main class mediathek.Main
        java.lang.UnsupportedClassVersionError: mediathek/Main has been compiled by a more recent version of the Java Runtime (class file version 64.0), this version of the Java Runtime only recognizes class file versions up to 61.0
