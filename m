From: "smacz42" <smacz42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Tue, 27 Jan 2026 03:02:53 +0000
Message-ID: <100205.c3802809020@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-3802809020
X-GitHub-Login: smacz42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time I try that, I get this:

```
Unable to list users with logind: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
warning: error(s) occurred while switching to the new configuration
```

I'm assuming that it's trying to restart dbus, but also use it for the switch at the same time, which is failing.

This is on 25.05.

---

EDIT: It looks like only when I tried to put in extra config that this broke. It seems to be working fine for now, I'll report back if any of my other VMs have this same issue.
