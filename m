From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-homed support
Date: Fri, 21 Jan 2022 19:54:12 +0000
Message-ID: <91243.c1018814269@nixpkgs.nixlore.dev>
In-Reply-To: <91243@nixpkgs.nixlore.dev>
References: <91243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91243#issuecomment-1018814269
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this not inherently incompatible with declarative management in NixOS?

If I understand correctly, users.mutableUsers can already be set to allow non-declarative user management. Perhaps it would be possible to declare that a specific user is being managed through homed.
