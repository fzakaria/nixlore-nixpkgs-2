From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: Add NVENC support
Date: Wed, 26 May 2021 03:25:00 +0000
Message-ID: <124335.r668565635@nixpkgs.nixlore.dev>
In-Reply-To: <124335@nixpkgs.nixlore.dev>
References: <124335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124335#pullrequestreview-668565635
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me with 1 window on a gtx 1080. I guess it encodes each window separately and "consumer" cards can only encode one stream at a time without this patch. https://github.com/keylase/nvidia-patch

Reviewed-by: mvnetbiz <mvnetbiz@users.noreply.github.com>
