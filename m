From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik: 2.4.8 -> 2.4.13
Date: Wed, 28 Jul 2021 21:53:23 +0000
Message-ID: <131867.c888646030@nixpkgs.nixlore.dev>
In-Reply-To: <131867@nixpkgs.nixlore.dev>
References: <131867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131867#issuecomment-888646030
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's that flakiness it's just racing against traefik being ready to serve traffic. I don't think the test should bock the update in that situation (though fixing it would be nice to address regardless, but a sleep just seemed... lazy and inappropriate, whereas retrying until success seemed potentially misguided - hence why I didn't commit a fix last time.).
