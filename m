From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test*: remove perl test driver
Date: Fri, 28 Aug 2020 16:08:03 +0000
Message-ID: <96396.c682801452@nixpkgs.nixlore.dev>
In-Reply-To: <96396@nixpkgs.nixlore.dev>
References: <96396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96396#issuecomment-682801452
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig when hacking on tests you probably want to use `skipLint = true;`, IMHO those linting "errors" become rather annoying otherwise :)
