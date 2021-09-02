From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Thu, 02 Sep 2021 19:32:10 +0000
Message-ID: <136107.c911992937@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#issuecomment-911992937
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem comes from https://github.com/qt/qtbase/blob/dev/mkspecs/features/qt_plugin.prf#L84-L88. It tries to install plugins to qtbase's derivation when it should be installed in the plugin's derivation. if the @NixOS/qt-kde could help.
