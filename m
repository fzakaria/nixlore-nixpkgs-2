From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dive now failing to build on Darwin
Date: Tue, 19 Jul 2022 13:12:59 +0000
Message-ID: <181991.c1189037386@nixpkgs.nixlore.dev>
In-Reply-To: <181991@nixpkgs.nixlore.dev>
References: <181991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181991#issuecomment-1189037386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dive needs to update its vendoring, not reverting back to golang 1.17. Please don't pin programs needlessly to go 1.17 just because of this.
