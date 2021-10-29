From: "justin-sleep" <justin-sleep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build in Cherryview pinctrl driver
Date: Fri, 29 Oct 2021 16:58:23 +0000
Message-ID: <143252.c954899740@nixpkgs.nixlore.dev>
In-Reply-To: <143252@nixpkgs.nixlore.dev>
References: <143252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143252#issuecomment-954899740
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, trying to modify the config and build the kernel floods the console with messages related to the eMMC storage. I get `mmc0: Timeout waiting for hardware interrupt` or `mmc0: Got data interrupt 0x02000000 even though no data operation was in progress.` followed by an SDHCI register dump repeatedly. I'm not sure if that's related to the pinctrl drivers not being loaded correctly or if there's more at play with my particular device (like failing storage).
