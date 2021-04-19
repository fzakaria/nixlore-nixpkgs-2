From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: black screen on boot with sddm (with xorg 1.20.11)
Date: Mon, 19 Apr 2021 05:28:55 +0000
Message-ID: <119822.c822177776@nixpkgs.nixlore.dev>
In-Reply-To: <119822@nixpkgs.nixlore.dev>
References: <119822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119822#issuecomment-822177776
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had almost the same symptoms on my system with the black screen -- though I haven't had issues logging in from another TTY (which I assume is another, separate issue on your system)

From my display-manager log:

```
display-manager[2498]: Could not find provider with name modesetting
```

Disabling `hardware.nvidia.modesetting.enable` worked here. Not sure whether it's entirely related, but the timing and symptoms sure do seem to agree.
