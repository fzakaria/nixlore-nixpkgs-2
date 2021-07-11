From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Sun, 11 Jul 2021 21:27:15 +0000
Message-ID: <127461.c877864062@nixpkgs.nixlore.dev>
In-Reply-To: <127461@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#issuecomment-877864062
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're already depending on nss, can we maybe drop the gnutls dependency then?

I'm not sure why we switched to gnutls in the first place. Iirc when I tried looking into it I didn't manage to find a specific reason, and other distributions vary in choice between nss/gnutls, without a strong upstream recommendation.

I have no strong opinions on the topic, but I didn't want to switch either way without knowing what the reasoning behind the original choice was :)
