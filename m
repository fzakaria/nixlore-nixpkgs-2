From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 247.2 -> 247.3
Date: Fri, 12 Feb 2021 10:20:54 +0000
Message-ID: <111786.c778108646@nixpkgs.nixlore.dev>
In-Reply-To: <111786@nixpkgs.nixlore.dev>
References: <111786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111786#issuecomment-778108646
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My [extra-container](https://github.com/erikarvstedt/extra-container) utility also requires `/etc/systemd-mutable` for persistent or auto-starting containers. `/run/systemd` can't be used in this case.
A NixOS option like `systemd.mutable` might be a compromise. Let me know if I can help with the implementation.
