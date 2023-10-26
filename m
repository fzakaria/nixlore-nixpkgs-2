From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 26 Oct 2023 01:08:02 +0000
Message-ID: <260580.c1780262070@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#issuecomment-1780262070
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once the Qt6 bug is fixed, I will make another PR to simplify the derivation. Until then, I decided to go with the `buildFHSEnv` solution. This defines an `unwrapped` package that is a mostly-correct derivation but also uses `buildFHSEnv` on top to fix a few hard-coded paths in the bundled libraries. I tested this on NixOS and it works properly, I also made sure to test the audio/video calls.
