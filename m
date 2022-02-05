From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Sat, 05 Feb 2022 09:52:38 +0000
Message-ID: <157839.c1030591448@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1030591448
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Ah, gotcha. Yes, this could be an interesting solution. We could even have `boot.modprobe.useKernelCommandLine` as a quick and dirty solution for custom kernels.
