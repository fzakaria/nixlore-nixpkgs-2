From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modules: Nicer nice level handling
Date: Fri, 30 Jul 2021 17:47:47 +0000
Message-ID: <122847.c890054211@nixpkgs.nixlore.dev>
In-Reply-To: <122847@nixpkgs.nixlore.dev>
References: <122847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122847#issuecomment-890054211
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there should be a type for niceness values (like we have one for ports)? That way it's more discoverable for other people writing modules.

Since you're also renaming an option (in the freenet module), should that go in the release notes for 21.11?
