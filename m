From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: do not override extraLibraries in default package
Date: Mon, 27 Mar 2023 22:08:38 +0000
Message-ID: <222624.c1485923940@nixpkgs.nixlore.dev>
In-Reply-To: <222624@nixpkgs.nixlore.dev>
References: <222624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222624#issuecomment-1485923940
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `override` supports a function that is supplied previous arguments.
