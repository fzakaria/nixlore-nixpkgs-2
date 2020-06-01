From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda builder ignores deprecated modules
Date: Mon, 01 Jun 2020 12:13:53 +0000
Message-ID: <89287.c636824394@nixpkgs.nixlore.dev>
In-Reply-To: <89287@nixpkgs.nixlore.dev>
References: <89287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89287#issuecomment-636824394
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only ask because this currently blocks building agda-categories

How so? Does `agda-categories` need that module?

In that case I'd suggesting to patch `Everything.agda` or forking the standard library on our side temporarily, and file an upstream bug.
