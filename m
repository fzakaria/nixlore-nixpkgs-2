From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Tue, 26 Mar 2024 13:45:41 +0000
Message-ID: <166913.c2020474260@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-2020474260
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably need to remove all the panels that are not supported, or replace them with instructions how to do those things declaratively.

No, these settings should work. Not every NixOS deployment is a single-user system or system where every user can modify the configuration where that is reasonable. For example, in a company-wide setup especially with users served by LDAP or something like that, that would be a nightmare to maintain.
