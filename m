From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.9.8 -> 5.9.10
Date: Wed, 26 Apr 2023 22:55:37 +0000
Message-ID: <228225.c1524135397@nixpkgs.nixlore.dev>
In-Reply-To: <228225@nixpkgs.nixlore.dev>
References: <228225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228225#issuecomment-1524135397
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For stable, I'd suggest applying the provided patch https://download.strongswan.org/security/CVE-2023-26463/ because even though these are 0.0.x releases, they include some significant feature additions.
