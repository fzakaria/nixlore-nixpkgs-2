From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Mon, 31 Mar 2025 11:39:00 +0000
Message-ID: <191620.c2765966866@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2765966866
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like in OP I see this message:

```
[    87.779715] shutdown[1]: Could not detach DM /dev/dm-0: Device or resource busy
[    87.780182] shutdown[1]: Failed to finalize file systems, DM devices, ignoring.
```

I can't find the message in `journalctl -b-1`, I recorded it on video as the computer shuts down right after it shows. plymouth does work on shutdown if theme isn't set to `breeze`, just using the default. But the error still shows before the computer shuts down.
