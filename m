From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Sun, 23 May 2021 22:56:29 +0000
Message-ID: <124175.c846637151@nixpkgs.nixlore.dev>
In-Reply-To: <124175@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#issuecomment-846637151
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra started failing because this PR https://github.com/NixOS/nixpkgs/pull/121042 was merged yesterday which turns on `enableBloat` for the default `diffoscope` package--and ffmpeg/ffprobe is only included if `enableBloat` is.

Still, I recall testing `enableBloat` with diffoscope working not too long ago, so the underlying test failure has probably been caused by something else recently updated.
