From: "Occhioverde" <Occhioverde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 23 May 2025 13:10:00 +0000
Message-ID: <259641.c2904371922@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2904371922
X-GitHub-Login: Occhioverde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all!

I don't know if this is a problem with my system configuration, but since I activated the Cosmic module my computer started hanging at `A stop job is running for Session x of user rsacchetto (xs / 1min 30)` while shutting down; checking the logs with `journalctl -b -1 -e` yields the following warnings:

```
May 23 00:48:02 Ricky-InfinityBook systemd[1]: session-3.scope: Stopping timed out. Killing.
May 23 00:48:02 Ricky-InfinityBook systemd[1]: session-3.scope: Killing process 2255 (cosmic-settings) with signal SIGKILL.
May 23 00:48:02 Ricky-InfinityBook systemd[1]: session-3.scope: Killing process 2260 (notify-rs inoti) with signal SIGKILL.
May 23 00:48:02 Ricky-InfinityBook systemd[1]: session-3.scope: Killing process 19709 (n/a) with signal SIGKILL.
May 23 00:48:02 Ricky-InfinityBook systemd[1]: session-3.scope: Failed with result 'timeout'.
```

Is there some known problem with these services that I was unable to find, or am I the first one to experience this?
