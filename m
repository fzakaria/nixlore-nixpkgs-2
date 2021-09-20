From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Mon, 20 Sep 2021 16:36:15 +0000
Message-ID: <132319.c923090710@nixpkgs.nixlore.dev>
In-Reply-To: <132319@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#issuecomment-923090710
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onny awesome stuff. What are the plans from here? Once the ui is in place what happens if a sysadmin has set rules with the NixOS firewall declaratively? If a user modifies these NixOS rules with `opensnitch` the rules will come back as soon as the firewall is reloaded.
> 
> Thoughts?

I'm planning to add the UI part as a service/module to home-manager. I'm only using it to ask for all apps as default without any predefined rules. So this is not my use case and maybe someone else could add further config options?
