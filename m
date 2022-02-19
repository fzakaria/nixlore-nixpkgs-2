From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 19 Feb 2022 08:11:58 +0000
Message-ID: <102547.c1045964635@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1045964635
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

☝🏻 seems to work only if `services.pipewire.systemWide = false;` otherwise it spits:
```
feb 19 08:50:47 nixps systemd[1]: wireplumber.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
```
