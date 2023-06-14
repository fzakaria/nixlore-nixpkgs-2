From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ctranslate2: add withOneDNN, withOpenblas, withRuy
Date: Wed, 14 Jun 2023 18:34:20 +0000
Message-ID: <237788.c1591791448@nixpkgs.nixlore.dev>
In-Reply-To: <237788@nixpkgs.nixlore.dev>
References: <237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237788#issuecomment-1591791448
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, you'd create an `withOpenblas` argument on ctranslate2 instead of ripping it out like that. It works great with faster-whisper fwiw.
