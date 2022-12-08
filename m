From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] hydrus: 503 -> 519, switch to qt6
Date: Thu, 08 Dec 2022 23:53:21 +0000
Message-ID: <197991.c1343558601@nixpkgs.nixlore.dev>
In-Reply-To: <197991@nixpkgs.nixlore.dev>
References: <197991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197991#issuecomment-1343558601
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has changed to prefer pyqt6 on macos over pyside6 (and historically the nixpkgs package has shared quirks with the macos version), so I've packaged pyqt6-charts and changed to qt6 now
