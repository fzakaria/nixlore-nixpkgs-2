From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-socketio_4: drop
Date: Mon, 26 Jul 2021 06:56:56 +0000
Message-ID: <127841.c886429652@nixpkgs.nixlore.dev>
In-Reply-To: <127841@nixpkgs.nixlore.dev>
References: <127841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127841#issuecomment-886429652
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dotlambda - just so I understand, if I were to add a package that depends on these versions (I was considering doing this), would each user then be expected to add the required packageOverrides/overlays to their python environment?  Or would a package with this type of dependency just not be allowed in nixpkgs?  It is really annoying that the protocol and the libraries are versioned in this way...
