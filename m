From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: handle mkdir(2)
Date: Sun, 10 Oct 2021 08:02:03 +0000
Message-ID: <140784.c939426891@nixpkgs.nixlore.dev>
In-Reply-To: <140784@nixpkgs.nixlore.dev>
References: <140784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140784#issuecomment-939426891
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > IMHO, because it's a bugfix. Do you think it's risky?
> 
> Tests that are currently broken on 21.05 are likely disabled so they can't use this without being enabled again. Is libredirect used outside of the nix snadbox? I think libredirect is mostly used to redirect /etc/protocols and /etc/services.

glibc can actually redirect these now itself using environment variables. Those changes might be still in staging.
