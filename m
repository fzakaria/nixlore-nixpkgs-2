From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: fix tests
Date: Sun, 31 Jul 2022 00:40:03 +0000
Message-ID: <183963.c1200321366@nixpkgs.nixlore.dev>
In-Reply-To: <183963@nixpkgs.nixlore.dev>
References: <183963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183963#issuecomment-1200321366
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI version requires the CLI version, correct. I don't think they necessarily need to be the same version (I guess it depends on the changes), but yes, we cannot bump -gui until we get pyqt6 which is currently WIP. I've been running 1.6.3 for  a while locally (I don't use the GUI) but hadn't submitted it for nixpkgs due to the pyqt6 issue. In any case, without this PR *both* the cli and gui versions are broken.
