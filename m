From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Wed, 09 Mar 2022 11:28:52 +0000
Message-ID: <162063.c1062824792@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1062824792
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought you meant the comment as adding the two -- if we remove missingok we definitely want create, as otherwise a stopped service would get logrotate stuck. logrotates defaults here don't make sense.

If we also add create I don't mind removing the other two, but these are long-standing nixos defaults so might break some setup unlike the other two.
