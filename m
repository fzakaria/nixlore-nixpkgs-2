From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: don't depend on sudo
Date: Fri, 29 Jan 2021 16:45:24 +0000
Message-ID: <111030.c769917499@nixpkgs.nixlore.dev>
In-Reply-To: <111030@nixpkgs.nixlore.dev>
References: <111030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111030#issuecomment-769917499
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! With this pull request we are now using systemd's UID changing capabilities. Even without the sudo vulnerability, this appears much cleaner to me.
