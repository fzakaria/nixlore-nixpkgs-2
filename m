From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google API key used in Chromium (and Firefox) does not work
Date: Tue, 14 Jun 2022 17:54:18 +0000
Message-ID: <173758.c1155515853@nixpkgs.nixlore.dev>
In-Reply-To: <173758@nixpkgs.nixlore.dev>
References: <173758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173758#issuecomment-1155515853
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling is apparently not free, $5 per 1000 requests, and I have no idea how many requests to expect.

Also, I got some emails from Google:

> We have detected a publicly accessible Google API key associated with the following Google Cloud Platform project:
>
> Project NixOS aszlig (id: api-project-404761575300) with API key AIzaSyDGi15Zwl11UNe6Y-5XW_upsfyw31qwZPI
> 
> The key was found at the following URL: https://github.com/ryantrinkle/nixpkgs/blob/08125c601e274fdaa4051781fa32e8fd8bf46a39/pkgs/applications/networking/browsers/firefox/common.nix

which suggests we shouldn't be using API keys in this manner.
