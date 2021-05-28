From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Fri, 28 May 2021 19:52:48 +0000
Message-ID: <124785.r671603440@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#pullrequestreview-671603440
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These tests don't really check whether the configuration itself works. I use the vader plugin to test syntax and indentation of vim-nix, wrapping these customised vim packages in a test that runs some basic check could catch if things don't get applied.

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
