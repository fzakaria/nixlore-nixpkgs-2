From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [26.11] Build failure: python3Packages.openexr
Date: Wed, 09 Dec 2026 11:03:03 +0000
Message-ID: <599382.c7548881962@nixpkgs.nixlore.dev>
In-Reply-To: <599382@nixpkgs.nixlore.dev>
References: <599382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599382#issuecomment-7548881962
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209110303.v6tUVRyZ0aGrDyROKOXAzxSUUF-LtiCBm5P3TKUtBoU@z>

AFAIK this was resolved in `staging` with https://github.com/NixOS/nixpkgs/pull/591501

I was actually looking into this recently and updating python3Packages.openexr would fix it, but also needs updating of some widely used packages such as scikit-build-core. We can definitely backport these to 26.11 though. It will take a while until these changes will reach 26.11 sadly.
