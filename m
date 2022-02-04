From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Fri, 04 Feb 2022 13:27:17 +0000
Message-ID: <157839.c1029985117@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1029985117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are in our default kernel configurations, but what about custom kernel configurations?

Mhm maybe we can make this an option instead of appending strings and than people with custom kernels could generate a kernel module with all options in it.
