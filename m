From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata sends telemetry by default
Date: Mon, 09 Oct 2023 23:13:15 +0000
Message-ID: <260035.c1754046902@nixpkgs.nixlore.dev>
In-Reply-To: <260035@nixpkgs.nixlore.dev>
References: <260035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260035#issuecomment-1754046902
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From skimming Netdata source, it does look like `DO_NOT_TRACK`/`DISABLE_TELEMETRY` is honored mostly by Netdata's bespoke install scripts, and upon seeing that that is set, they output the `.opt-out-from-anonymous-statistics` file as part of the installation. Just provisioning the file on our side might be the most expedient way to accomplish this.
