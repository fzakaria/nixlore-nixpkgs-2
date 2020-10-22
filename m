From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:59:01 +0000
Message-ID: <101139.r514570417@nixpkgs.nixlore.dev>
In-Reply-To: <101139@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#pullrequestreview-514570417
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Great success!

Ofborg is green without any rebuilds, and I checked the import lists with the static mode, so it looks like this is a no-op (apart from the new symbols exposed).
