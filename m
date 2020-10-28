From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Wed, 28 Oct 2020 14:17:14 +0000
Message-ID: <101790.c717963432@nixpkgs.nixlore.dev>
In-Reply-To: <101790@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#issuecomment-717963432
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It seems those are AVX instructions failing. Perhaps we've got some hardware differences. Does it work if you remove the AVX?
