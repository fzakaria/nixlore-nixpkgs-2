From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sat, 21 Jan 2023 13:04:41 +0000
Message-ID: <193757.c1399248172@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1399248172
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late to the party but perhaps something like what was done with the git module ( https://github.com/NixOS/nixpkgs/pull/207063 ) could be done here. This would allow arbitrary ordering of options (for `Include` and what not)
