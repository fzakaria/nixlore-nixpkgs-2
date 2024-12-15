From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv silently fails to mount if directory exists on host
Date: Sun, 15 Dec 2024 21:09:35 +0000
Message-ID: <101256.c2544067251@nixpkgs.nixlore.dev>
In-Reply-To: <101256@nixpkgs.nixlore.dev>
References: <101256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101256#issuecomment-2544067251
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to submit a PR to drop `chrootenv` and back `buildFHSUserEnv` by `bubblewrap`. Most of this work has already been done.
