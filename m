From: "circular17" <circular17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: Mark as broken
Date: Thu, 28 Dec 2023 18:42:48 +0000
Message-ID: <181093.c1871409904@nixpkgs.nixlore.dev>
In-Reply-To: <181093@nixpkgs.nixlore.dev>
References: <181093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181093#issuecomment-1871409904
X-GitHub-Login: circular17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

The issue has been fixed. It was related to Qt5 way of handling timers on forms. The change https://github.com/bgrabitmap/lazpaint/commit/11b9c647dd96edaf4a3240a3683493fb37a0e0e0 is on the `master` branch of lazpaint and is not as such a new version.

There will probably be a new version at some point, but in the meantime, is there a way for me to make it convenient for the build process on NixOS?

Regards
