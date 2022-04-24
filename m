From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.51 -> 0.10.52
Date: Sun, 24 Apr 2022 02:25:00 +0000
Message-ID: <169275.c1107688691@nixpkgs.nixlore.dev>
In-Reply-To: <169275@nixpkgs.nixlore.dev>
References: <169275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169275#issuecomment-1107688691
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog and changes look reasonable, built and ran abiword on x86_64-linux


https://github.com/GNOME/goffice/compare/GOFFICE_0_10_51...GOFFICE_0_10_52

Morten:
  - Improve GOComboBox css styling.
  - Reimplement GOActionComboStack using GtkComboBox.
  - Introspection fixes.
  - Documentation fixes.
  - Fix go_{add,sub}_epsilon{,l} confusion in fallback code for win32.

B.S:
  - Fix long double problem with go_dtoa.
