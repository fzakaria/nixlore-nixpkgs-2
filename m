From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-01-12
Date: Sat, 22 Jan 2022 12:03:40 +0000
Message-ID: <154708.c1019218085@nixpkgs.nixlore.dev>
In-Reply-To: <154708@nixpkgs.nixlore.dev>
References: <154708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154708#issuecomment-1019218085
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to meson 0.60 causes all builds with unknown options to fail instead of warn (see https://github.com/NixOS/nixpkgs/pull/156160 for example). Is there a way to detect all such builds automatically, for example by searching for `meson.*ERROR` in all the logs of a given evaluation?
