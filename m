From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 18:17:23 +0000
Message-ID: <237938.c1593528459@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1593528459
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to using mismatched revisions

you have stable and unstable so could be causing your issue depending on where you're using them

Remove unneeded channels or pin them in your config when using flakes
