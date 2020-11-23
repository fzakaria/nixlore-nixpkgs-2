From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wsdd: init at 0.6.2
Date: Mon, 23 Nov 2020 07:31:55 +0000
Message-ID: <104520.c731980715@nixpkgs.nixlore.dev>
In-Reply-To: <104520@nixpkgs.nixlore.dev>
References: <104520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104520#issuecomment-731980715
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working if runnig in test VM
wsdd --interface eth0 --verbose --discovery
```
2020-11-23 10:12:38,157:wsdd INFO(pid 2046): using pre-defined UUID fd3a88ed-...-...
2020-11-23 10:12:38,157:wsdd WARNING(pid 2046): Discovery enabled but no listen option provided. Falling back to port 5359
2020-11-23 10:12:38,159:wsdd INFO(pid 2046): joined multicast group ('239.255.255.250', 3702) on 192. ... .221%eth0
2020-11-23 10:12:40,248:wsdd INFO(pid 2046): joined multicast group ('ff02::c', 3702, 22364, 2) on fe80::...:d2d5%eth0
2020-11-23 10:12:43,254:wsdd INFO(pid 2046): 192. ... .221:44651(eth0) - - "ProbeMatches urn:uuid:45e06928-...-... UDP" - -
2020-11-23 10:12:43,255:wsdd INFO(pid 2046): 192. ... .221:44651(eth0) - - "ResolveMatches urn:uuid:47aae12f-...-... UDP" - -
2020-11-23 10:12:43,261:wsdd INFO(pid 2046): discovered TECH in Workgroup:WORKGROUP on 192. ... .221%eth0
```
With nixos/tests i can't do the test.
