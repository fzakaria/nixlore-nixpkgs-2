From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: link to pulseaudio
Date: Thu, 10 Aug 2023 16:07:39 +0000
Message-ID: <247726.c1673514349@nixpkgs.nixlore.dev>
In-Reply-To: <247726@nixpkgs.nixlore.dev>
References: <247726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247726#issuecomment-1673514349
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the build configs are different enough that we can't use the same patch for both?

Exactly: QT 5 is on qmake, while 6 is cmake. The build files have completely different structure.
