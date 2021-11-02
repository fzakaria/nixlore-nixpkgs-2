From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: add linux_5_15 aliases
Date: Tue, 02 Nov 2021 06:19:09 +0000
Message-ID: <144166.c957132045@nixpkgs.nixlore.dev>
In-Reply-To: <144166@nixpkgs.nixlore.dev>
References: <144166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144166#issuecomment-957132045
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I missed the change :o
> 
> I had been using `linuxPackages_` for a while a while and went by inertia. Better change my config then.

The idea was that if you want a versioned package, then you use `linuxKernel.*` directly.
The unversioned variants were kept, so as to not break most ppls configs (and its more of an interface saying "I want the latest kernel").
