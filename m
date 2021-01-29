From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.brottsplatskartan: init at 1.0.5
Date: Fri, 29 Jan 2021 22:00:25 +0000
Message-ID: <110816.c770073326@nixpkgs.nixlore.dev>
In-Reply-To: <110816@nixpkgs.nixlore.dev>
References: <110816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110816#issuecomment-770073326
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those who do are enthusiasts who are able to package the dependencies they miss anyway.

Indeed, but I like to think that if the dependencies are present then people can save time and not have to repeat the work. Also, some dependencies are useful if one is interested in common IoT stuff.

> As far as I know, the NixOS module is still not able to work around the onboarding process and there is no upstream documentation of how to skip it. That means that the configuration is not actually entirely declarative.

The documentation is having holes. At some point in the future everything will probably be configured through the web interface and stored in `.storage`. My hacky way for now is to write the data in `.storage` right after the installation. Will not work for all situations of course. 

> Configuration can in principle be done in YAML but it seems like Home Assistant is moving towards configuration from the web interface.

The "move-away-from-YAML" decision makes the usage easier for the average users when discovery is helping and the platforms are popular. The downside is flexibility was lost and the mixture at the moment 

> To be fair, I haven't had a real look at Home Assistant in a long time, so my information might be outdated.

No, they are pretty much match with mine :wink: .
