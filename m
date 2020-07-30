From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 21:18:39 +0000
Message-ID: <92912.c666707465@nixpkgs.nixlore.dev>
In-Reply-To: <92912@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#issuecomment-666707465
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the problem was there before, I re added the wrapper but for the moment I don't see how to fix the missing ssh-agent inside the nixpkgs-review shell, normally it simply looks up in the PATH
