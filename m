From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pytest-testmon
Date: Wed, 20 Apr 2022 12:16:10 +0000
Message-ID: <169114.c1103863609@nixpkgs.nixlore.dev>
In-Reply-To: <169114@nixpkgs.nixlore.dev>
References: <169114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169114#issuecomment-1103863609
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-testmon is a python module therefore the commit message should be `python39Packages.pytest-testmon: fix build`

currently python3Packages points to python39Packages, however if we use `python3Packages` in the commit name then our ci won't build the package
