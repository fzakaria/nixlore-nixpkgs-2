From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 11:02:26 +0000
Message-ID: <205123.r1209885784@nixpkgs.nixlore.dev>
In-Reply-To: <205123@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#pullrequestreview-1209885784
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's looking great, and it works on my desktop where the previous PR did not.

There is still the issue that auto-discovery fails to interact with bare NVMe devices, but you seem to have already found the udev rule to resolve that. So I wonder whether we want to include it in the module.
