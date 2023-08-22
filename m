From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: 10.20.0 -> 10.20.1; added maintainer
Date: Tue, 22 Aug 2023 21:53:48 +0000
Message-ID: <250476.c1688980416@nixpkgs.nixlore.dev>
In-Reply-To: <250476@nixpkgs.nixlore.dev>
References: <250476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250476#issuecomment-1688980416
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I can potentially see why. Seems that azcopy also has an update notifier that will print a new line with details of a new update if one is available when running any command and flag combination. I'll remove the passthru tests.
