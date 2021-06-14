From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add extraPackages option
Date: Mon, 14 Jun 2021 18:23:46 +0000
Message-ID: <126759.c860896087@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759#issuecomment-860896087
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between `readWritePaths` and `path` would be that one is necessary to achieve the functionality while the other is merely convenient. The argument for consistency is a strong one, however. Since I also have found myself wanting to extend module-generated (and -named) units in the past, maybe an RFC to create a generic way to do this for all options of a unit, instead of having to add equivalents one by one, would be useful. 🤔
