From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd unit doesn't report IP traffic
Date: Tue, 17 Nov 2020 17:45:44 +0000
Message-ID: <104070.c729092233@nixpkgs.nixlore.dev>
In-Reply-To: <104070@nixpkgs.nixlore.dev>
References: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070#issuecomment-729092233
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I at least can not reproduce on unstable, the accounting works fine here.

```
systemctl status systemd-timesyncd.service | grep IP:
         IP: 1.5K in, 1.3K out
```
