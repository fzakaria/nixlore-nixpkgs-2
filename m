From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-json-exporter: unstable-2017-10-06 -> 0.2.0
Date: Sat, 26 Dec 2020 08:11:59 +0000
Message-ID: <107587.c751333877@nixpkgs.nixlore.dev>
In-Reply-To: <107587@nixpkgs.nixlore.dev>
References: <107587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107587#issuecomment-751333877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An option in the service definition to overwrite the package would be nice, too!

Why is this needed? `.package`-options are usually implemented if modifying the package in question with an overlay is a bad idea because it would mean that a lot of leaf-packages would require a rebuild as well. An example for that would be `systemd`.
