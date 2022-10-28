From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Fri, 28 Oct 2022 05:10:44 +0000
Message-ID: <197876.c1294465181@nixpkgs.nixlore.dev>
In-Reply-To: <197876@nixpkgs.nixlore.dev>
References: <197876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197876#issuecomment-1294465181
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed all of the commits and added running the service as a DynamicUser

the only downside is the user may not own the log file location, so the service will break until you change the config
