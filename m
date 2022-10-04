From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Tue, 04 Oct 2022 21:20:59 +0000
Message-ID: <193757.c1267591120@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1267591120
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why not. It uses `mkRenamedOptionModule`, which offers a neat migration path.

Ideally before the end of the month, where we will restrict breaking changes.

I currently don't have the capacity to do a full review unfortunately. Maybe @aanderse can take a look?
