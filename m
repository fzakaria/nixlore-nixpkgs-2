From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Mon, 30 Jan 2023 16:49:52 +0000
Message-ID: <207081.c1408971091@nixpkgs.nixlore.dev>
In-Reply-To: <207081@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#issuecomment-1408971091
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens : Please have a look and help decide, which is better. This now changes your derivation and doesn't just add a different one. 
Without using the AppImage, essential integrations like Strava will not work, since the API Key is baked in the binary. Therefore I personally think it is more useful in the AppImage form (as it then uses the API keys of the developers)
