From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Fri, 07 Jul 2023 23:52:19 +0000
Message-ID: <233981.r1520345964@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#pullrequestreview-1520345964
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reword the commit as:

------------------

Modifying the state of graphical-session.target breaks things that try to run before the target is fully reached. This is wrong behavior and should not happen.

This change affect users of window managers, that will need some sort of a manual workaround.

----------------
