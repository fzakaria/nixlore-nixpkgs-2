From: "mkaply" <mkaply@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Mon, 24 May 2021 17:07:44 +0000
Message-ID: <121826.c847199437@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-847199437
X-GitHub-Login: mkaply
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you definitely should be setting MOZILLA_OFFICIAL. It basically means "not a developer built build"
Our official builds don't set MOZ_TELEMETRY_REPORTING, but telemetry is still reported. I'm investigating why.
