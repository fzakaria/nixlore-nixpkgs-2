From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment: add qt6 plugin prefix to profileRelativeSessionVariables
Date: Fri, 27 May 2022 13:33:35 +0000
Message-ID: <174904.c1139624539@nixpkgs.nixlore.dev>
In-Reply-To: <174904@nixpkgs.nixlore.dev>
References: <174904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174904#issuecomment-1139624539
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However input methods is a thing crucial to those who need it, and without a unified API for them, Qt plugins is the only way to make them work.

Input methods won't even work as plugins: every time there is a new Qt release, this will break every installed program. As a temporary measure to get fcitx working, you could add that plugin _only_ to `QT_PLUGIN_PATH` when fcitx is enabled.
