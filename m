From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2022.3.5 -> 2022.3.6
Date: Tue, 22 Mar 2022 21:41:21 +0000
Message-ID: <165293.c1075671939@nixpkgs.nixlore.dev>
In-Reply-To: <165293@nixpkgs.nixlore.dev>
References: <165293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165293#issuecomment-1075671939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- axis fails due expat related problems in `xmltodict` (`xml.parsers.expat.ExpatError: out of memory: line 1, column 0`)
- efergy runs into a connnection problem (`pyefergy.exceptions.ConnectError`)
- energy works for me
- gdacs fails in `aio-georss-client` with `xml.parsers.expat.ExpatError: out of memory: line 1, column 0`
- geo_rss_event fails in `georss-client` with `xml.parsers.expat.ExpatError: out of memory: line 1, column 0`
- google works for me
- ign_sismologia fails in xmltodic (`xml.parsers.expat.ExpatError: out of memory: line 1, column 0`)
- nws fails in metar, we could pick ac3b97e4fbb80ddb7c041293bda1ce04a64152be
- qld_bushfire fails in georss_client (`xml.parsers.expat.ExpatError: out of memory: line 1, column 0`)
