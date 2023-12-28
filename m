From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-mkswap mkswap binary not available
Date: Thu, 28 Dec 2023 23:56:33 +0000
Message-ID: <252991.c1871631326@nixpkgs.nixlore.dev>
In-Reply-To: <252991@nixpkgs.nixlore.dev>
References: <252991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252991#issuecomment-1871631326
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 23.11 does include the aformentionned commit (7a3730f90153d136709069d28e2b131f622a2012). I have confirmed that it works fine now on stable. A similar problem seem to exist with `options.systemd.repart.partitions`, but that's for another issue.
