From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Thu, 01 Dec 2022 13:55:13 +0000
Message-ID: <203506.c1333803306@nixpkgs.nixlore.dev>
In-Reply-To: <203506@nixpkgs.nixlore.dev>
References: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506#issuecomment-1333803306
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/proc/self/exe always links to the unwrapped binary (this was the case with shell wrappers at least), I don't know how it passes the test. argv0 should return the name of the wrapper though.
