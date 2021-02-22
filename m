From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Mon, 22 Feb 2021 01:37:56 +0000
Message-ID: <113657.c782981690@nixpkgs.nixlore.dev>
In-Reply-To: <113657@nixpkgs.nixlore.dev>
References: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657#issuecomment-782981690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.
> 
> What about the case that the perl is used at runtime in a hashbang, and pinned with `patchShebangs`?
> 
> In that case, should `perl` be a `buildInputs` or `nativeBuildInputs`?

I think it goes to buildInputs. That check might need some more work to have less false positives.
