From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Tue, 22 Aug 2023 14:20:11 +0000
Message-ID: <250640.r1589513650@nixpkgs.nixlore.dev>
In-Reply-To: <250640@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#pullrequestreview-1589513650
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 250640` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- parrot

---

Small nit, otherwise LGTM. Only tested up to the point where I would have to set up a new bot account for the API access to work, which I CBA to do:
```
$ env DISCORD_TOKEN="1" DISCORD_APP_ID="2" parrot
Fatality! Parrot crashed because: Http(UnsuccessfulRequest(ErrorResponse { status_code: 401, url: Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("discord.com")), port: None, path: "/api/v10/users/@me", query: None, fragment: None }, error: DiscordJsonError { code: 0, message: "401: Unauthorized", errors: [] } }))
```
