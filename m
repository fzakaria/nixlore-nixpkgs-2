From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{pyqt3d,pyqtchart,pyqtdatavisualization}: init; python3Packages.pyqt5: add options
Date: Fri, 12 May 2023 22:34:39 +0000
Message-ID: <230545.c1546389274@nixpkgs.nixlore.dev>
In-Reply-To: <230545@nixpkgs.nixlore.dev>
References: <230545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230545#issuecomment-1546389274
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built:

- python310Packages.pyqt3d
- python310Packages.pyqt3d.dev
- python310Packages.pyqt3d.dist
- python310Packages.pyqtchart
- python310Packages.pyqtchart.dev
- python310Packages.pyqtchart.dist
- python310Packages.pyqtdatavisualization
- python310Packages.pyqtdatavisualization.dev
- python310Packages.pyqtdatavisualization.dist
- python311Packages.pyqt3d
- python311Packages.pyqt3d.dev
- python311Packages.pyqt3d.dist
- python311Packages.pyqtchart
- python311Packages.pyqtchart.dev
- python311Packages.pyqtchart.dist
- python311Packages.pyqtdatavisualization
- python311Packages.pyqtdatavisualization.dev
- python311Packages.pyqtdatavisualization.dist

As noted in an earlier comment, I removed pyqt5-stubs because it needs a full-featured pyqt5, which could conflict with the other pyqt5 from python3Packages. Instead I will move it into the application package (nitrokey-app2) in a separate PR, so that this one single package uses the different pyqt5.
