From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-ng: init at 0.2.1
Date: Sat, 05 Nov 2022 11:54:19 +0000
Message-ID: <196957.r1169399773@nixpkgs.nixlore.dev>
In-Reply-To: <196957@nixpkgs.nixlore.dev>
References: <196957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196957#pullrequestreview-1169399773
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is pretty much a 1:1 copy of the regular protonup, perhaps we should unify the packages.

TBH, you could probably just override the regular one with a new source and metadata.

OR or we just remove the old one and alias it. Upstream has clearly given up on protonup: https://github.com/AUNaseef/protonup/issues/25

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
