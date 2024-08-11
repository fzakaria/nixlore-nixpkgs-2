From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp isn't working
Date: Sun, 11 Aug 2024 16:44:15 +0000
Message-ID: <213177.c2282821185@nixpkgs.nixlore.dev>
In-Reply-To: <213177@nixpkgs.nixlore.dev>
References: <213177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213177#issuecomment-2282821185
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any prerequisites for the service to work? I enabled it, but https://one.one.one.one/help stills shows `No` for every entry. I also tried to run `warp-cli registration new` and restarting the service, but it still does not work.

I'm also getting this error, not sure if it's relevant:

```
Aug 11 23:36:26 $HOST warp-svc[1115]: 2024-08-11T16:36:26.383Z ERROR warp::root_ca: This OS does not support custom root CA management
```
