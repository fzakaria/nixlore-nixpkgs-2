From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker run --add-host=NAME:host-gateway does not work
Date: Mon, 17 Feb 2025 09:55:50 +0000
Message-ID: <211124.c2662599673@nixpkgs.nixlore.dev>
In-Reply-To: <211124@nixpkgs.nixlore.dev>
References: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124#issuecomment-2662599673
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker usually creates `docker0` (and other bridge interfaces with `docker network create`). Check your network interfaces using `ip link`
