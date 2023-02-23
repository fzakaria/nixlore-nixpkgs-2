From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Thu, 23 Feb 2023 21:52:17 +0000
Message-ID: <217843.c1442478271@nixpkgs.nixlore.dev>
In-Reply-To: <217843@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#issuecomment-1442478271
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that came to my mind is that jefferson is a CLI application in the first place, so `buildPythonApplication` could be a better fit and maybe relocating under `pkgs/tools/filesystems/` would be a better match. Do you have a library use-case for it?

Also It should be exposed in the top level IMHO.

I'll let the others chime in on that.
