From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.0 -> 1.4.3
Date: Wed, 26 Jan 2022 00:05:10 +0000
Message-ID: <156731.c1021724631@nixpkgs.nixlore.dev>
In-Reply-To: <156731@nixpkgs.nixlore.dev>
References: <156731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156731#issuecomment-1021724631
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good to me.
The `exec` you added will probably fix some issue I was running on local. I supply the release cookie path, but plausible complains of not finding the cookie anyway.
Also nh2 has a change that would start plausible in non distributed mode. I think that will remove the need for a cookie in that case.
Making the cookie mandatory for now is definitely the right thing to do.

As far as I'm concerned, this can be merged. I'll wait in case you want to get more eyes on it.
