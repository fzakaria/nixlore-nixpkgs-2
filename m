From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colord-kde: fix missing buildInput
Date: Sun, 03 Sep 2023 15:12:39 +0000
Message-ID: <252004.c1704330868@nixpkgs.nixlore.dev>
In-Reply-To: <252004@nixpkgs.nixlore.dev>
References: <252004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252004#issuecomment-1704330868
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Colour Management kcm still complains about QML errors, namely that "org.kde.kirigamiaddons.treeview" is not installed. Does the package need to be added to the QML import path explicitly or something?

EDIT: or does it perhaps have to be added to the System Settings package instead?
