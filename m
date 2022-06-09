From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/localtimed: hopefully fix geoclue
Date: Thu, 09 Jun 2022 12:03:53 +0000
Message-ID: <175831.c1151035991@nixpkgs.nixlore.dev>
In-Reply-To: <175831@nixpkgs.nixlore.dev>
References: <175831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175831#issuecomment-1151035991
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm OK, I do understand. Does this mean that both services, `geoclue2` and `localtimed` are not expected to work together, or that they only do not work in conjunction with Home Manager? In the former case, we should open an issue here at Nixpkgs, in the latter, we may want to report the issue to the Home Manager developers.
