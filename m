From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Tue, 07 Jun 2022 17:12:59 +0000
Message-ID: <174306.c1148946384@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1148946384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... then the env var is missing in python's `os.environ["NIXOS_QT_CONF"]`

Where is that python run? In the same build? Another build? At runtime? Sounds to me like we want to wrap the binary and enforce the env. Would that work?
