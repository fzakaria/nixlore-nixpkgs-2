From: "rbartlensky" <rbartlensky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackages: Fix postPatch phase.
Date: Mon, 30 Nov 2020 09:18:16 +0000
Message-ID: <89531.c735661120@nixpkgs.nixlore.dev>
In-Reply-To: <89531@nixpkgs.nixlore.dev>
References: <89531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89531#issuecomment-735661120
X-GitHub-Login: rbartlensky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hopefully this patch fixes the issue.
> 
> Please test this with a patch that contains a `;`.

I am not sure I understand what you are asking for. The workaround to this issue is to use `;` (example: 
`postPatch = "patchShebangs .; ";`) , notice the `;` in the `postPatch`. Are you asking whether this particular workaround works?
