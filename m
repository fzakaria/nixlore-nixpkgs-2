From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Sun, 18 Oct 2020 19:29:37 +0000
Message-ID: <98536.c711406003@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-711406003
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, was able to get this working. `qtquickcontrols` was getting prefixed first in `QML2_IMPORT_PATH`, and so it was always picking up the previous version

![Selection_044](https://user-images.githubusercontent.com/7673602/96377904-9414cb00-113d-11eb-9606-5100f06d1334.png)
