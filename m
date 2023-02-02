From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: don't reference build bash & disallowedReferences nativeBuildInputs & cross to passthru.tests
Date: Thu, 02 Feb 2023 16:21:52 +0000
Message-ID: <214207.r1281402496@nixpkgs.nixlore.dev>
In-Reply-To: <214207@nixpkgs.nixlore.dev>
References: <214207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214207#pullrequestreview-1281402496
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I wonder if we can use disallowedReferences in the cross case to prevent this from regressing again?

Reviewed-by: flokli <flokli@users.noreply.github.com>
