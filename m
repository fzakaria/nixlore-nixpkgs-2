From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-snmp-exporter: 0.22.0 -> 0.25.0
Date: Sun, 14 Jan 2024 16:29:30 +0000
Message-ID: <251882.c1890998264@nixpkgs.nixlore.dev>
In-Reply-To: <251882@nixpkgs.nixlore.dev>
References: <251882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251882#issuecomment-1890998264
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WilliButz Looking at the changelogs I'm not sure to see the security issue. Is this for this https://github.com/prometheus/snmp_exporter/pull/968 ?

There are breaking changes in the 0.23.0 version, we will not be able to backport it to 23.11.
