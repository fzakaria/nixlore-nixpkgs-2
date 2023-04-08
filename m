From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapper: support more options
Date: Sat, 08 Apr 2023 16:32:10 +0000
Message-ID: <221750.c1500927595@nixpkgs.nixlore.dev>
In-Reply-To: <221750@nixpkgs.nixlore.dev>
References: <221750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221750#issuecomment-1500927595
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is your recommendation that the documented options also use SHOUTING_CAPS?

Yes.

> If so, the existing subvolume and fstype would then want to be renamed to SUBVOLUME and FSTYPE, which I am happy to do; should I leave in support for the old names with some sort of deprecation warning?

Yes. Please leave in the old names and modify their type to `nullOr ...`, set the `default` value to `null`, then add an entry to `warnings` or `assertions` advising these options aren't supported anymore.
