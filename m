From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.yaml does not generate the well known YAML although JSON is a subset of YAML
Date: Fri, 13 Aug 2021 20:41:19 +0000
Message-ID: <133802.c898709697@nixpkgs.nixlore.dev>
In-Reply-To: <133802@nixpkgs.nixlore.dev>
References: <133802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133802#issuecomment-898709697
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW why is there a YAML format exporter if it's the same as JSON?

Probably for people who don't know this and so you know you could use extended features of yaml. Maybe also so the implementation could be changed later. It simply shows what format the file actually is.

Edit: (wanted to try out if I can close issues with maintainer permission - feel free to reopen if you still like this to get changed)
