From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's checkhealth returns an error for perl
Date: Thu, 12 Aug 2021 22:14:53 +0000
Message-ID: <132368.c898003094@nixpkgs.nixlore.dev>
In-Reply-To: <132368@nixpkgs.nixlore.dev>
References: <132368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132368#issuecomment-898003094
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are on point :) I will try to change the Error to a warning upstream so that it's less stressful. As for nixpkgs, if no one is using a perl plugin, there is no reason ti implement this. I dont know of any perl plugin but if there is a provider there must be one ?! maybe check the other repos of the provider author. But right now the lua plugins are the hot stuff indeed.
