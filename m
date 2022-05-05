From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 05 May 2022 22:49:51 +0000
Message-ID: <171666.c1119110873@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#issuecomment-1119110873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing a mass rebuild of everything and probably has more than this one eval error. Please take a look which doc output are pretty big (maybe 10+ MB) and do targeted extra outputs.
