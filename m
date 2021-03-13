From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.werkzeug,python3Packages.aiohttp,python3Packages.async-upnp-client: fix build; pythonPackages.urllib3: disable failing test
Date: Sat, 13 Mar 2021 00:11:15 +0000
Message-ID: <115564.c797825771@nixpkgs.nixlore.dev>
In-Reply-To: <115564@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564#issuecomment-797825771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get urllib3 to pass the tests without disabling many tests.

~~@FRidh Can we skip this staging-next cycle and merge staging again? There where some commits for urllib3 on there already.~~

I got it building. aarch probably still fails and I and @mweinelt suspect that the tests are flaky.
