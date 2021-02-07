From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webrtc-audio-processing: 0.3.1 -> 1.0
Date: Sun, 07 Feb 2021 16:22:04 +0000
Message-ID: <112293.c774702305@nixpkgs.nixlore.dev>
In-Reply-To: <112293@nixpkgs.nixlore.dev>
References: <112293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112293#issuecomment-774702305
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized after submitting the PR that pulseaudio still cannot take the new code. And distributions package this as a different package; it has a different pkg-config name too... maybe we have to keep both then. I'll rework this.
