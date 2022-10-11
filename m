From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.12.0 -> 0.12.1
Date: Tue, 11 Oct 2022 09:02:38 +0000
Message-ID: <195474.c1274354818@nixpkgs.nixlore.dev>
In-Reply-To: <195474@nixpkgs.nixlore.dev>
References: <195474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195474#issuecomment-1274354818
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing, `lowdown` belongs to `nativeBuildInputs`, since it is needed only for building and not for running the software. Sorry about telling you earlier it belongs to `buildInputs`.
