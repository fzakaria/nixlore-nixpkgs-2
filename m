From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.34 -> 0.35
Date: Wed, 10 Jun 2020 10:42:52 +0000
Message-ID: <90038.c641918507@nixpkgs.nixlore.dev>
In-Reply-To: <90038@nixpkgs.nixlore.dev>
References: <90038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90038#issuecomment-641918507
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, trying to compile this with 0.34 fails because of changes to the doc generator... we probably have to write the buildPhase manually now to make it compile Crystal first and then use the compiled version to generate the docs.
