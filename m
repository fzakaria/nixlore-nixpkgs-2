From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 21 Feb 2021 09:27:40 +0000
Message-ID: <113244.c782826586@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-782826586
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
As far as I can see, this module automatically also turns onn postgres, cron, redis and postfix, am I right?
But if I want to run any of these on another host, they are still enabled on the host where sourcehut runs on, right?
Maybe I'm mistaken, but maybe this would be an idea?
