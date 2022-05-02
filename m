From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: non-invasive fix for permanent disconnects on unstable network (e.g. laptops) from dyndns endpoints
Date: Mon, 02 May 2022 16:59:51 +0000
Message-ID: <140890.c1115123463@nixpkgs.nixlore.dev>
In-Reply-To: <140890@nixpkgs.nixlore.dev>
References: <140890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140890#issuecomment-1115123463
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem, exactly on a laptop with no permanent connection. If time allows I should be able to review soon.

@jian-lin  I think it's okay to keep the same interval, after all the invariant is "I want this peer to be refreshed every X seconds" and when the connection is brought back up you can expected it to have the right IP after X seconds
