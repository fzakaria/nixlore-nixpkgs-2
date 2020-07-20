From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: fix GOFLAGS
Date: Mon, 20 Jul 2020 00:09:52 +0000
Message-ID: <93455.c660732445@nixpkgs.nixlore.dev>
In-Reply-To: <93455@nixpkgs.nixlore.dev>
References: <93455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93455#issuecomment-660732445
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the only package that uses `GOFLAGS` like this. Supporting `{build,install,make}Flags`, etc when we override the default phases is something I've been thinking about but that's another PR.
