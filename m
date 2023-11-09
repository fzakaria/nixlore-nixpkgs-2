From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 11:00:04 +0000
Message-ID: <256230.c1803613671@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1803613671
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall, LGTM.
Haven't gotten around to testing yet, but I can't find anything blatantly wrong with the implementation.
I'll give it an approval once the passthru issue is addressed (or dismissed, since I'm unsure), and I test something.
Will probably just make a quick custom test using this with ``rocm-smi`` or something.
AFAIK ``allowedPatterns`` should allow me to do so.
