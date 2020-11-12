From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Thu, 12 Nov 2020 13:50:34 +0000
Message-ID: <102840.c726089794@nixpkgs.nixlore.dev>
In-Reply-To: <102840@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#issuecomment-726089794
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should nextcloud-client be included in this? 22167ae45fb27fac1e6aec7d1bf6ce82516fcb12 pinned it to 5.14, but at the moment it segfaults on launch for me. If I switch it to `libsForQt5.callPackage ../applications/networking/nextcloud-client { };` then it launches and runs fine.
