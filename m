From: "alienman5k" <alienman5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Sat, 16 Nov 2024 17:31:11 +0000
Message-ID: <247024.c2480677022@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2480677022
X-GitHub-Login: alienman5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm running into the same issue. Is there currently a workaround?
> 
> @szh `mesonCheckFlags = [ "--timeout-multiplier" "0" ];`

Where is this setting supposed to be set? Should I override an existing package that is failing (p11-kit) and add this attribute?
