From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: 0.4.5 -> 0.4.6
Date: Thu, 11 Feb 2021 22:45:27 +0000
Message-ID: <112810.c777842715@nixpkgs.nixlore.dev>
In-Reply-To: <112810@nixpkgs.nixlore.dev>
References: <112810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112810#issuecomment-777842715
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handled through RtAudio and RtMidi. We unconditionally built vendored versions of them previously, now we've added CONFIG options to find & use the system-provided ones instead.
