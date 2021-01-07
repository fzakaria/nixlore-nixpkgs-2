From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs 20.09 release is gone
Date: Thu, 07 Jan 2021 08:54:16 +0000
Message-ID: <108568.c755978074@nixpkgs.nixlore.dev>
In-Reply-To: <108568@nixpkgs.nixlore.dev>
References: <108568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108568#issuecomment-755978074
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this is a concerning side effect of embedding the release tags to directly to NixPkgs instead of managing them in a specific repository (ie. deprecating nixpkgs-channels). All in sudden, any NixPkgs commiter is de-facto granted with the release manager ACLs.

It seems like there's sadly no way to grant write/edit/delete access for a tag to a specific set of people on the github interface.

We're all human and make mistake on a hourly basis. Knowing there are ~150 NixPkgs committers, I'm concerned about this being bound to happen again.
