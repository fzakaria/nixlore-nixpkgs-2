From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 20:20:11 +0000
Message-ID: <176152.c1150368173@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1150368173
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mmlb I like the sound of those. Just be careful with the `n+=1` I think you do need more of it as before we got (in effect) `n+=2` in certain cases.

Yep, I totally missed that in the snippet. The actual commit has it though. I ended simplifying what I had in the snippet further too.
