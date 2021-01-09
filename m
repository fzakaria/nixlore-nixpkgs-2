From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/acme: Backport account missing fixes
Date: Sat, 09 Jan 2021 23:23:04 +0000
Message-ID: <107769.c757382990@nixpkgs.nixlore.dev>
In-Reply-To: <107769@nixpkgs.nixlore.dev>
References: <107769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107769#issuecomment-757382990
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here to report yet another ACME bug.  After I finally had it all working upgrading to the latest NIxOS 20.09 broke my certs again!

```
Jan 09 23:12:52 kilgrave systemd[1]: Starting Renew ACME certificate for [redacted]...
Jan 09 23:12:53 kilgrave acme-[redacted]-start[590]: 2021/01/09 23:12:53 Account [redacted] is not registered. Use 'run' to register a new account.
```

Is there anything I can provide from the logs or whatnot that will help?
