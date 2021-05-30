From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 00:58:03 +0000
Message-ID: <124315.c850921464@nixpkgs.nixlore.dev>
In-Reply-To: <124315@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#issuecomment-850921464
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the input.

> Edit: I'm not 100% sure about unite because of xprop and clock-override because of gettext. Maybe add some easy way to add some extra buildInputs.

If those are only used at build time, they do not matter. Those building ("building") the extensions on extensions.gnome.org will have done that step for us. The important question is whether or not these dependencies are required at runtime.
