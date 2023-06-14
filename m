From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ctranslate2: add withOneDNN, withOpenblas, withRuy
Date: Wed, 14 Jun 2023 19:03:20 +0000
Message-ID: <237788.c1591826572@nixpkgs.nixlore.dev>
In-Reply-To: <237788@nixpkgs.nixlore.dev>
References: <237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237788#issuecomment-1591826572
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does ctranslate2 choose the preferred backend? At the moment I think enabling all free ones is the best approach for the default package. If libretranslate breaks, then it should disable the backend that breaks it, no?
