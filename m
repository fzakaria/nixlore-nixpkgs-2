From: "garaiza-93" <garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: Missing `xxd` dependency and write protections
Date: Wed, 07 Jun 2023 19:10:20 +0000
Message-ID: <226086.c1581366998@nixpkgs.nixlore.dev>
In-Reply-To: <226086@nixpkgs.nixlore.dev>
References: <226086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226086#issuecomment-1581366998
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've put in a PR here just in case to address the write permissions issue. Basically, it adds write permissions to the language files before and after it's updated. https://github.com/sonic2kk/steamtinkerlaunch/pull/824

Just keeping y'all up to speed
