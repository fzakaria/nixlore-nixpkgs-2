From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sat, 04 May 2024 01:44:04 +0000
Message-ID: <219578.c2093949768@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-2093949768
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved with https://github.com/NixOS/nixpkgs/pull/298259

The NDI library now fetches the src from NDI directly resolving the user interaction necessary for installing obs-ndi. I've also got a new PR up to update obs-ndi if anyone is interested in helping review it 😄 

https://github.com/NixOS/nixpkgs/pull/308938
