From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Wed, 19 Oct 2022 15:12:51 +0000
Message-ID: <195416.c1284173227@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1284173227
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a conversation with SuperSandro and he told me that:

- the postInstall hook is messy and i should just loop over all shell scripts and add the deps to all of them
- for the different backends I should write a nixos module instead of telling users to configure it manually in `longDescription`.

I am going to rewrite this.
