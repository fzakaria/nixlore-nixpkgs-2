From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Mon, 08 Nov 2021 21:30:22 +0000
Message-ID: <141018.c963592834@nixpkgs.nixlore.dev>
In-Reply-To: <141018@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#issuecomment-963592834
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some questions:

If logging type is `systemd`, `php-systemd` needs to be present on the system. Is this the case? Or do we have to take care of that too?

If logging type is `file`, we should probably also add an option to cover the file name, i.e., `"logfile" => "nextcloud.log"`.
