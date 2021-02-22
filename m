From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 22:10:11 +0000
Message-ID: <100177.c783711018@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783711018
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is exactly the sort of churn I am trying to *avoid* by using NixOS. It's possible that scanning the release notes for breaking changes is not a step listed in the upgrade documentation because it's not typically necessary. Using the language features of Nix and nixpkgs has, in my experience, provided the "if it builds, it works" behavior I've come to rely on.

Breaking a working configuration should not be done lightly. I'm not yet convinced that "malicious pre-start script" is a threat I need to defend against.
