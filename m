From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.57.1_=E2=86=92_0.58.0?=
Date: Wed, 30 Jun 2021 09:57:34 +0000
Message-ID: <124806.c871262944@nixpkgs.nixlore.dev>
In-Reply-To: <124806@nixpkgs.nixlore.dev>
References: <124806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124806#issuecomment-871262944
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the run_target change is the problem. Depending on how many 
projects it affects, we would either need to spin up a Hydra jobset to 
stabilize this or, if the breakage is minor, we could merge this to 
staging and stabilize it in staging-next.

The issue is that we do not know how large the breakage is. And I 
currently do not have the capacity to work on this. Anyone feel free to 
take this over.

mayl ***@***.***> napsal Wed, Jun 30 2021 at 02:34:29 
-0700:
> I'm interested in using the new wrap-db features of v0.58.1 and just 
> curious when I can expect this in nixpkgs? Is the run-target change 
> in meson a blocker for merging this? Because just updating the 
> version breaks systemd its slightly annoying to grab the updated 
> meson in an overlay...
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
