From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: support cross-compilation
Date: Thu, 12 May 2022 16:58:47 +0000
Message-ID: <172280.c1125222812@nixpkgs.nixlore.dev>
In-Reply-To: <172280@nixpkgs.nixlore.dev>
References: <172280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172280#issuecomment-1125222812
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't generally have options for tests, but also these aren't being run as part of the checkPhase anyway... Is there any reason to even build these? Do they even get installed to $out?
