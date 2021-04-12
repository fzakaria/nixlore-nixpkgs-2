From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge staging-next into staging
Date: Mon, 12 Apr 2021 23:06:46 +0000
Message-ID: <119255.c818299944@nixpkgs.nixlore.dev>
In-Reply-To: <119255@nixpkgs.nixlore.dev>
References: <119255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119255#issuecomment-818299944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pretty sure this is done after a `staging-next` cycle is merged into master, it's then merged into staging, and then the next `staging-next` cycle begins
> 
> correct me if I'm wrong cc FRidh

Master gets merged every 6 hours into staging-next and that every 6 hours into staging. See https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/merge-staging.yml#L24
