From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Tue, 05 Dec 2023 14:29:35 +0000
Message-ID: <216493.c1840904620@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-1840904620
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we first make sure, that libva can find your driver?

```
nix shell nixpkgs#libva-utils -c vainfo
```

Then check the following issue for how to get some logs from Firefox wrt driver selection through the use of VAAPI hardware decoding of videos.

https://github.com/NixOS/nixpkgs/issues/157061
