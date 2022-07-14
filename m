From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] crosvm: 100.14526.0.0-rc1 -> 103.3
Date: Thu, 14 Jul 2022 16:16:52 +0000
Message-ID: <173255.c1184635990@nixpkgs.nixlore.dev>
In-Reply-To: <173255@nixpkgs.nixlore.dev>
References: <173255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173255#issuecomment-1184635990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a further modification to the update script to skip manifest-versions and look in the crosvm repo directly, since manifest-versions doesn't seem to ever have the release builds any more.  More info in the commit message.

And while I'm here, I've thrown in a crosvm update.
