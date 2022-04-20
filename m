From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools: enable support for Darwin
Date: Wed, 20 Apr 2022 03:15:04 +0000
Message-ID: <169379.c1103427520@nixpkgs.nixlore.dev>
In-Reply-To: <169379@nixpkgs.nixlore.dev>
References: <169379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169379#issuecomment-1103427520
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wine64Packages.*Full failures are due to a build failure in `libpulseaudio`. Looks like the update to 15.0 doesn’t build on Darwin. I’ll see if I can fix that and open a separate PR if I can.
