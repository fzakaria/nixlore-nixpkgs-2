From: "aquifolly" <aquifolly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: init at 0.8.3
Date: Fri, 21 Jul 2023 18:39:12 +0000
Message-ID: <241587.c1646100278@nixpkgs.nixlore.dev>
In-Reply-To: <241587@nixpkgs.nixlore.dev>
References: <241587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241587#issuecomment-1646100278
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it builds but the default binary appears to be set to `lutgen-rs` but `lutgen` is the actual binary,
so using `nix run` fails to run it
