From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Thu, 11 Apr 2024 17:11:24 +0000
Message-ID: <241386.c2050142587@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#issuecomment-2050142587
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. In this sense it is reasonable to treat the xontribs as sub-packages under `passthru.xontribs`.

On the other hand, I think we should not "force" NixOS over the user. I approve the NixOS additions, however it does not look nice to remove the wrappers we were using before...

(or am I confusing something?)
