From: "thomashoneyman" <thomashoneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.15.2 -> 0.15.3-3
Date: Wed, 25 May 2022 15:15:26 +0000
Message-ID: <174485.c1137423451@nixpkgs.nixlore.dev>
In-Reply-To: <174485@nixpkgs.nixlore.dev>
References: <174485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174485#issuecomment-1137423451
X-GitHub-Login: thomashoneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree these should not be in nixpkgs (I'm on the PureScript core team). These prereleases are meant for users to be able to check compiler work continuously and are not intended as stable releases. For example, while these prereleases can be downwloaded from NPM using `npm i purescript@next`, a normal installation `npm i purescript` will not download a prerelease version.

Perhaps this is something that could be changed in https://github.com/ryantm/nixpkgs-update so that prereleases are omitted, at least for this package?
