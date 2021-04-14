From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: update to 1.20.0, replace zlib to zlib-ng
Date: Wed, 14 Apr 2021 13:01:34 +0000
Message-ID: <118338.c819499447@nixpkgs.nixlore.dev>
In-Reply-To: <118338@nixpkgs.nixlore.dev>
References: <118338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118338#issuecomment-819499447
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Do you need this in nginxStable? If not, we could just update nginxMainline and only have the override to zlib-ng there.
