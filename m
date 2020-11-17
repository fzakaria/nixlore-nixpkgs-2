From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd unit doesn't report IP traffic
Date: Tue, 17 Nov 2020 20:32:45 +0000
Message-ID: <104070.c729184799@nixpkgs.nixlore.dev>
In-Reply-To: <104070@nixpkgs.nixlore.dev>
References: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070#issuecomment-729184799
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same, I can't reproduce on unstable nor 20.09 (x86_64):

```
~ » systemctl status systemd-timesyncd.service| grep IP
         IP: 1014B in, 3.8K out
```
