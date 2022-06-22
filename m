From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Wed, 22 Jun 2022 10:29:07 +0000
Message-ID: <178441.r1014926051@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#pullrequestreview-1014926051
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not super familiar with passthru but yeah since it's an input to server you could replace it with anything, in this case an overriden frontend grabbed from passthru

so yeah that looks fine

---

As for the remaining eval/IFD issues I think it's because you need to set offlineCache or it just does it magically with IFD stuff
