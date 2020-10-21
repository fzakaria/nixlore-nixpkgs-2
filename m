From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Json Query-All fails on MacOS
Date: Wed, 21 Oct 2020 22:37:30 +0000
Message-ID: <101094.c713916412@nixpkgs.nixlore.dev>
In-Reply-To: <101094@nixpkgs.nixlore.dev>
References: <101094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101094#issuecomment-713916412
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, at a high level I'm not sure how the query system works

If 
- every package was represented by a json file (just using a format I'm more familiar with)
- and there was cli tool that downloaded the .tar.gz and extracted those package-json files (different packages for different queries)
- if one package was malformed (corrupted json) 

Couldn't the cli tool still get the info for all the packages that didn't have a problem? @vcunat 

Wouldn't the corrupt package info be corrupt for everyone?


I don't understand how serialized package information could be parsed for one OS but not another OS
