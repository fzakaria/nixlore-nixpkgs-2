From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/jitsi: support JWT auth
Date: Wed, 28 Dec 2022 07:47:25 +0000
Message-ID: <207886.c1366439778@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886#issuecomment-1366439778
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are working, something is going on with the auth on a real setup though.

```
Dec 28 07:44:20 localhost prosody[26499]: conference.jitsi.my.domain:token_verification: Session token: nil, session room: nil
Dec 28 07:44:20 localhost prosody[26499]: conference.jitsi.my.domain:token_verification: Will verify token for user: focus@auth.jitsi.my.domain/focus, room: abominableantscrawlpolitely@conference.jitsi.my.domain/focus
Dec 28 07:44:20 localhost prosody[26499]: conference.jitsi.my.domain:token_verification: room to check: (nil)
Dec 28 07:44:20 localhost prosody[26499]: conference.jitsi.my.domain:token_verification: Token nil not allowed to join: abominableantscrawlpolitely@conference.jitsi.my.domain/focus
```
