From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Fri, 20 Jan 2023 01:32:40 +0000
Message-ID: <211673.c1397819168@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1397819168
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most of this PR would be acceptable in a more complete form. It appears to use upstream U-Boot (although we should update U-Boot generally rather than pinning a specific version for this device), and assuming it uses upstream ATF, that should be fine as well. I'm not sure how `mox-boot-builder` fits into everything, but it looks like it fills a similar role to tools we already include for Amlogic devices.

@samueldr is more concerned about vendor specific code than I am though, so it's really his call.
