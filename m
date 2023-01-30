From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Mon, 30 Jan 2023 22:01:54 +0000
Message-ID: <207081.c1409417694@nixpkgs.nixlore.dev>
In-Reply-To: <207081@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#issuecomment-1409417694
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry, I didn't see this when doing my upgrade. My personal preference would be to split this into a second package, something like `golden-cheetah-bin`. I have no need for any of the cloud services and thus would prefer the nixpkgs-native build. There are other examples of this, such as `osu-lazer` and `osu-lazer-bin`.

I'd be happy to help maintain that version if you want to include me though. Thoughts?
