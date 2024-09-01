From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package and module request: calcom - open-source Calendly alternative
Date: Sun, 01 Sep 2024 14:26:26 +0000
Message-ID: <205601.c2323364264@nixpkgs.nixlore.dev>
In-Reply-To: <205601@nixpkgs.nixlore.dev>
References: <205601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205601#issuecomment-2323364264
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started working on this but ultimately decided it's not worth it because of the unfree licensing situation. It's currently impossible to build calcom without the parts covered by their proprietary enterprise license agreement: https://github.com/calcom/cal.com/issues/13575

Instead, I will look into packaging https://github.com/thunderbird/appointment as a FOSS alternative.
