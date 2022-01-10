From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipykernel: drop unneeded debugpy dependency to reduce closure size
Date: Mon, 10 Jan 2022 17:52:28 +0000
Message-ID: <154290.r848154051@nixpkgs.nixlore.dev>
In-Reply-To: <154290@nixpkgs.nixlore.dev>
References: <154290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154290#pullrequestreview-848154051
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't add any flags for dependencies. Users can choose to add packages themselves when using `python3.withPackages`. Just remove this optional dependency.

Also, this now means people can end up with two versions of the same package in one closure. That's not good.
