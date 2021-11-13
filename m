From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop hangs after logging in with kernel >=5.10.76
Date: Sat, 13 Nov 2021 08:59:24 +0000
Message-ID: <145721.c967864282@nixpkgs.nixlore.dev>
In-Reply-To: <145721@nixpkgs.nixlore.dev>
References: <145721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145721#issuecomment-967864282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experienced the same issue on 5.10.77. It was also reported on the amdgpu bug tracker: https://gitlab.freedesktop.org/drm/amd/-/issues/1778 (though that report claims 5.10.76 was still fine)

In any case it should be fixed in Linux 5.10.78 (#145358).
