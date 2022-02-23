From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvidia x86 64 vulkan icd
Date: Wed, 23 Feb 2022 12:46:33 +0000
Message-ID: <158276.c1048746660@nixpkgs.nixlore.dev>
In-Reply-To: <158276@nixpkgs.nixlore.dev>
References: <158276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158276#issuecomment-1048746660
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we perhaps roll this back?

Steam has been mostly broken since it was merged, and #157907 looks like it has some distance to go. If the change in this PR is necessary, then it'd be better to revert the revert as part of #157907.
