From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.1 -> 5.1.1
Date: Thu, 01 Sep 2022 12:48:19 +0000
Message-ID: <189170.c1234233206@nixpkgs.nixlore.dev>
In-Reply-To: <189170@nixpkgs.nixlore.dev>
References: <189170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189170#issuecomment-1234233206
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't obs-studio-plugins.obs-ndi inherit the hydraPlatform limitation (just as broken does) because it is a dependency?

It does as hydra doesn't try to build it? ofborg and nixpkgs-review don't work quite the same way so they still count it as a rebuild.

> As a workaround: I can mark hydraPlatform at obs-studio-plugins.obs-ndi too.

I don't see the point in doing this as it doesn't scale, the underlying issue should be fixed.
