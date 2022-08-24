From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Wed, 24 Aug 2022 04:33:09 +0000
Message-ID: <182889.c1225178406@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1225178406
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > error 23:15:18.559640-0400 kernel Sandbox: req(42655) deny(1) mach-lookup com.apple.trustd.agent
> 
> I know you most likely did add it correctly, but this log message is saying otherwise and I have no clue why that would be the case.

Sorry, my bad, I assumed that it was right since `nix-shell` rebuilt `nix` after I added the line to the patch, but I see now that I wasn't added to the output. All these years and I do not how to edit a patch file right (I keep forgetting to fix the ranges in the `@@` header).

I'll try again, this time making sure the line is in `sandbox-network.sb`.
