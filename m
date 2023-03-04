From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: fix file picker and `substituteInPlace`
Date: Sat, 04 Mar 2023 16:39:12 +0000
Message-ID: <219170.c1454797651@nixpkgs.nixlore.dev>
In-Reply-To: <219170@nixpkgs.nixlore.dev>
References: <219170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219170#issuecomment-1454797651
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `--replace "''${XDG...` commands seem to break substituteInPlace silently.
> 
> It is not broken, it just needs to be escaped properly.

Yes. Didn't we fix that?
