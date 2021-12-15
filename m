From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Wed, 15 Dec 2021 15:32:37 +0000
Message-ID: <150548.c994905651@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-994905651
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works On My Machine :tm: 

The lack of configuration should not be a problem for simple setups where everything just goes straight from/to the default sound card with an autodetected device profile, i.e. the vast majority of use cases... Although I'm not entirely sure how much overlap that crowd has with the NixOS userbase ;). Either way it's off by default so it shouldn't really be able to break any existing setups.

Please add assertions to make `pipewire-media-session.enable` and `wireplumber.enable` mutually exclusive to slightly reduce the risk of people shooting themselves in the foot, like requested in the review earlier. After that I'd say this is good for merging.
