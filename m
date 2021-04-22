From: "deifactor" <deifactor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP defaults to `powersave` scheduler, which results in terrible performance on recent kernels
Date: Thu, 22 Apr 2021 01:36:33 +0000
Message-ID: <119746.c824472106@nixpkgs.nixlore.dev>
In-Reply-To: <119746@nixpkgs.nixlore.dev>
References: <119746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119746#issuecomment-824472106
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I wonder if it's reasonable to somehow detect if the CPU is too old and warn the user "hey, this is going to cause *very* bad performance issues, this is probably not what you want". I don't know how actual Nix maintainers feel, but IMO enabling the default should Just Work, even if that means not doing what upstream does.

@andersk Yeah, I had to make that change in my hardware config too. I don't remember what it was set to on machine init, but I remember I changed it to powersave at some point.
