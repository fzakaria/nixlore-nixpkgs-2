From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: During nixos-rebuild switch --upgrade: proc-sys-fs-binfmt_misc.mount is not active, cannot reload
Date: Mon, 14 Feb 2022 12:24:14 +0000
Message-ID: <155485.c1039025998@nixpkgs.nixlore.dev>
In-Reply-To: <155485@nixpkgs.nixlore.dev>
References: <155485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155485#issuecomment-1039025998
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fall into the same `else` block as the services - hence the same as services. Maybe we should do `stopIfChanged=false` for automount units?
