From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia_x11_vulkan_beta: 470.62.13 -> 515.49.14
Date: Wed, 24 Aug 2022 22:00:57 +0000
Message-ID: <188191.c1226462432@nixpkgs.nixlore.dev>
In-Reply-To: <188191@nixpkgs.nixlore.dev>
References: <188191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188191#issuecomment-1226462432
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR looks ok to me, but I had to check why the utility programs (settings,persistenced) are of a newer branch because they tend to completely disable functionality if they can't lookup certain features in the userspace libraries.

It appears that originally the latest older branch was used, but this was changed in #148274 without explanation. Using the `515.48.07` release might result in less potential compatibility issues.
