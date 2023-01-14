From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Sat, 14 Jan 2023 18:33:35 +0000
Message-ID: <210417.c1382882535@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1382882535
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hah, `resumeCommands` also uses a service! but it covers all the suspend modes, and using that is much more likely to not fail awkwardly if new ones were ever to be introduced.
