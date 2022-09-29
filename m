From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix PR #193175
Date: Thu, 29 Sep 2022 10:41:47 +0000
Message-ID: <193495.c1262098841@nixpkgs.nixlore.dev>
In-Reply-To: <193495@nixpkgs.nixlore.dev>
References: <193495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193495#issuecomment-1262098841
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, do I understand correctly that `config` here was just the `config` value passed in by the module system (the one containing the final values of all NixOS options), and that it ended up just shadowing itself?  And wasn't actually used in at least some of the functions it was passed into?  Trying to follow what this did before makes my head hurt.
