From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] mediatomb: use ffmpeg instead of ffmpeg_3
Date: Fri, 28 May 2021 14:33:41 +0000
Message-ID: <124757.r671367331@nixpkgs.nixlore.dev>
In-Reply-To: <124757@nixpkgs.nixlore.dev>
References: <124757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124757#pullrequestreview-671367331
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

what was tested:
- mediatomb builds successfully
- mediatomb NixOS test continues to fail, but this is due to gerbera
- mediatomb NixOS test succeeds when removing all gerbera-specific tests

what was **not** tested:
- actual real-world usage of mediatomb

Having a mediatomb that builds and passes tests in 21.05 is preferrable over a situation where mediatomb is insecure and the alternative gerbera *might* be broken as it does not pass tests.

Reviewed-by: schmittlauch <schmittlauch@users.noreply.github.com>
