From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PHY_ROCKCHIP_PCIE and PCIE_ROCKCHIP_HOST
Date: Fri, 11 Jun 2021 17:57:05 +0000
Message-ID: <126615.r682093380@nixpkgs.nixlore.dev>
In-Reply-To: <126615@nixpkgs.nixlore.dev>
References: <126615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126615#pullrequestreview-682093380
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Enabling it outright to yes for all users is not a solution. Especially if there are issues that this is working around; maybe that will cause more issues elsewhere on probe. (Though unlikely)
