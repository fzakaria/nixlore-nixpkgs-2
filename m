From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamPackages.steam: add udev rules
Date: Thu, 24 Dec 2020 06:25:25 +0000
Message-ID: <107481.c750766159@nixpkgs.nixlore.dev>
In-Reply-To: <107481@nixpkgs.nixlore.dev>
References: <107481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107481#issuecomment-750766159
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I can verify that with this version udev rules are present
```
ls /etc/udev/rules.d/ | grep steam 
60-steam-input.rules
60-steam-vr.rules
```

and  controller is recognized by Steam.
