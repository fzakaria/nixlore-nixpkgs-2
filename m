From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 14 Apr 2023 07:55:02 +0000
Message-ID: <225513.c1508089609@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1508089609
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbh69840 I can't reproduce that problem. I think it will work as long as you have a writable depot in `JULIA_DEPOT_PATH`. The latest code adds `~/.julia` to this path if it's empty. Are you using the latest code? (You can also do `export JULIA_DEPOT_PATH=$(mktemp -d)`)
