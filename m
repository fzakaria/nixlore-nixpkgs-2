From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rinetd: init at 0.73
Date: Wed, 28 Jun 2023 21:42:16 +0000
Message-ID: <234520.c1612145181@nixpkgs.nixlore.dev>
In-Reply-To: <234520@nixpkgs.nixlore.dev>
References: <234520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234520#issuecomment-1612145181
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs could you not link to issues, that are watched by so many people.
And your suggestion to self merge could be a trap or a honest suggestion, I'm not sure what is worse.

@Janik-Haag you could have some sanity checks with `passthru.tests.version` utilising `testers.testVersion`.
```
Cannot nix-instantiate `rinetd.passthru.tests' because:
error: attribute 'tests' in selection path 'rinetd.passthru.tests' not found
```
