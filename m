From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: build without dbus-launch
Date: Mon, 20 Feb 2023 19:38:29 +0000
Message-ID: <217347.c1437473864@nixpkgs.nixlore.dev>
In-Reply-To: <217347@nixpkgs.nixlore.dev>
References: <217347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217347#issuecomment-1437473864
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested against master and the affected output file is unchanged by removing `dbus-launch`, so I'm confident this is a safe change.
