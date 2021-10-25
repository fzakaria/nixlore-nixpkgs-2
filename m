From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Mon, 25 Oct 2021 23:49:30 +0000
Message-ID: <139657.c951426061@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-951426061
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDDM defaulted to the Plasma Wayland session for me, which gives a bad experience because Wayland is so broken. Is that an intentional effect of this pull request, or is it just some bad state left over state from my testing something else?

This happened to me too. I think it's because the sessions are sorted alphabetically and it chooses the first one.

There seems to be https://github.com/sddm/sddm/issues/326.
