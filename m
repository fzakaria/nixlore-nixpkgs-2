From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Tue, 29 Nov 2022 22:39:02 +0000
Message-ID: <203000.c1331409923@nixpkgs.nixlore.dev>
In-Reply-To: <203000@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#issuecomment-1331409923
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/logicmonitor/terraform-provider-logicmonitor
https://github.com/ondrejsika/terraform-provider-vercel
These two don't have a license but it's a simple fix.

`ondrejsika/vercel` hasn't been updated for two years and it prominently links to the official `vercel` provider so we'd probably want to switch to it anyway but let's see it anyone actually needs it first.

https://github.com/vmware/terraform-provider-nsxt
License but no `spdx_id`, the other vmware terraform repos do have a `spdx_id` so upstream should be fine with fixing it.

https://github.com/checkly/terraform-provider-checkly
Actually seems like the github api is broken for this one, it has a license but it's ignored? The repo is fork but it's doesn't actually point to the original repo. It was also added to nixpkgs this year so it's likely still being used, I've added an override for it as I doubt it can be fixed in the repo. Guess I'll open a ticket with github.

I'm planning to merge this in ~24hrs.
