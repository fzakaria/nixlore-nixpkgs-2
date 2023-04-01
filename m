From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 13.0.1 -> 14.0.0
Date: Sat, 01 Apr 2023 20:18:37 +0000
Message-ID: <224264.c1493106734@nixpkgs.nixlore.dev>
In-Reply-To: <224264@nixpkgs.nixlore.dev>
References: <224264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224264#issuecomment-1493106734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't ``xvfb-run.meta.available`` be ``lib.meta.availableOn stdenv.hostPlatform xvfb-run``?
