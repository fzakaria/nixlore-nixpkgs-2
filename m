From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Tue, 01 Jun 2021 09:01:29 +0000
Message-ID: <114559.c851958912@nixpkgs.nixlore.dev>
In-Reply-To: <114559@nixpkgs.nixlore.dev>
References: <114559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559#issuecomment-851958912
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for #125079.
`ffmpeg_3` is now deprecated. Newer OpenJFX is required to use `ffmpeg`. Newer OpenJFX requires newer Gradle, which is broken on i686. We cannot compute hash of `deps`.
