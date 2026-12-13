From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fzf-fish: force load fishtape for the checkPhase
Date: Sun, 13 Dec 2026 03:07:42 +0000
Message-ID: <410155.c7664892654@nixpkgs.nixlore.dev>
In-Reply-To: <410155@nixpkgs.nixlore.dev>
References: <410155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410155#issuecomment-7664892654
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for the attempt on this bug.

The logs seem to indicate that it's not just fishtape or git or fd that are missing, but rather the whole test shell setup that is not taken into account at all. My guess is that Darwin does something different for the test env setup, and that something is broken there.

I'm not a Darwin user myself, so I can't really help more. But I'd recommend digging into a possible issue in the test setup phase, for a fix that targets the root cause instead of the symptom.
