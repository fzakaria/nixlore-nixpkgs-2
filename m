From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 10:30:33 +0000
Message-ID: <146737.c974628921@nixpkgs.nixlore.dev>
In-Reply-To: <146737@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737#issuecomment-974628921
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if I understood the request correctly. Do I have to move the override into a separate file? (I see similar overrides in the same file btw, didn't know it's not allowed)

It's allowed but I think it's a bit better to put it in a separate file, since it's not really a temporary override but more of a separate package.
