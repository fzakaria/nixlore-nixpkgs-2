From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: add xxd to the nativeBuildInputs
Date: Sat, 07 Oct 2023 21:43:25 +0000
Message-ID: <259137.r1663111404@nixpkgs.nixlore.dev>
In-Reply-To: <259137@nixpkgs.nixlore.dev>
References: <259137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259137#pullrequestreview-1663111404
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built with `enableAirplay2 = true`, started `nqptp` first as required when you build with this flag, and was able to stream from my iPhone successfully. Also confirmed that it works normally (no `nqptp` required) when built without `enableAirplay2`. LGTM.

Reviewed-by: devusb <devusb@users.noreply.github.com>
