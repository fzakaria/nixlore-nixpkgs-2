From: "felixsanz" <felixsanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include support for rootless container and user creation in oci-containers
Date: Sat, 07 Oct 2023 13:21:05 +0000
Message-ID: <112902.c1751711800@nixpkgs.nixlore.dev>
In-Reply-To: <112902@nixpkgs.nixlore.dev>
References: <112902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112902#issuecomment-1751711800
X-GitHub-Login: felixsanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is not possible to just add an option like `podmanUser: "1000:100";` and use that User inside systemd's generated service file? the `podman run` command will be executed by the user specified in that option
