From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix hook-tmpl patch
Date: Sat, 16 Jul 2022 18:45:26 +0000
Message-ID: <181299.c1186263319@nixpkgs.nixlore.dev>
In-Reply-To: <181299@nixpkgs.nixlore.dev>
References: <181299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181299#issuecomment-1186263319
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think prepending is better than appending, so that project-specific dependencies are preferred

I'm not sure if I understand -- if we prepend the pre-commit path, this would cause it to be preferred over whatever is currently in PATH, which would be the opposite of what you're describing, no? Ideally we'd append it, to achieve what you're describing wrt project-specific dependencies.
