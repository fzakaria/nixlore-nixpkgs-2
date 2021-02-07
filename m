From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 07 Feb 2021 20:49:18 +0000
Message-ID: <109561.c774758409@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-774758409
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It times out a couple times, but the last two lines indicate the server has started.

```
Feb 07 15:40:13 leoservices matrix-dendrite-start[8247]: time="2021-02-07T20:40:13.096367083Z" level=info msg="Dendrite version 0.3.5" func="NewBaseDendrite\n\t" >
Feb 07 15:40:13 leoservices matrix-dendrite-start[8247]: time="2021-02-07T20:40:13.118697969Z" level=info msg="Starting external Monolith listener on :8008" func=>
```
