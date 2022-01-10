From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Mon, 10 Jan 2022 16:16:38 +0000
Message-ID: <144708.c1009040062@nixpkgs.nixlore.dev>
In-Reply-To: <144708@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#issuecomment-1009040062
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some debugging on a non-NixOS system regarding my problem in https://github.com/BespokeSynth/BespokeSynth/issues/680 and we might be "missing" some dependencies at runtime. (Or rather they get dynamically loaded so a wrapper or some patchelfing is needed instead of adding them to `buildInputs`.) I'll give an update on this later this week.
