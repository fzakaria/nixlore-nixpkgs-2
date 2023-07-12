From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: json-encoded variables viable in unit and manage script
Date: Wed, 12 Jul 2023 15:48:12 +0000
Message-ID: <243084.c1632787809@nixpkgs.nixlore.dev>
In-Reply-To: <243084@nixpkgs.nixlore.dev>
References: <243084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243084#issuecomment-1632787809
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I'm not sure I understand. There was a regression in the paperless module that didn't depend on whether toShellVars is broken but the actual integration in paperless was. Shouldn't that be tested now that we caught it in a broken state?
