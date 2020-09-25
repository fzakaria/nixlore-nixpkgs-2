From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Fri, 25 Sep 2020 08:38:25 +0000
Message-ID: <98506.r496218960@nixpkgs.nixlore.dev>
In-Reply-To: <98506@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#pullrequestreview-496218960
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks mostly good to me now, except some minor formatting things. The question about the relation to home-manager still remains though. My worry is that we now have at least three (`.override`, nixos-module, home-manager module) just-so-slightly different ways to configure `neovim`. That might add to the confusion. What do you think? Maybe this should at least match the home-manager UX exactly, or we keep it in home-manager entirely and just suggest people to use that.
