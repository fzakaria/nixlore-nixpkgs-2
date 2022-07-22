From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix 0.23.8 on darwin
Date: Fri, 22 Jul 2022 16:20:45 +0000
Message-ID: <182299.c1192737893@nixpkgs.nixlore.dev>
In-Reply-To: <182299@nixpkgs.nixlore.dev>
References: <182299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182299#issuecomment-1192737893
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds for me on Darwin, but I cannot approve since I am a bit lost about `stdenv.hostPlatform.darwinSdkVersion` (if it should be `targetPlatform` or `hostPlatform`), because no other package seems to use it.
