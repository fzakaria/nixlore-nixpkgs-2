From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-bin: 7.2.0 -> 7.4.1
Date: Sat, 09 Sep 2023 21:04:05 +0000
Message-ID: <246661.c1712612114@nixpkgs.nixlore.dev>
In-Reply-To: <246661@nixpkgs.nixlore.dev>
References: <246661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246661#issuecomment-1712612114
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the above report that on Wayland only the old version works, I propose:

```
onlyoffice-bin_7_2 = ...
onlyoffice-bin_7_4 = ...

onlyoffice-bin = onlyoffice-bin_7_2;
onlyoffice-bin_latest = onlyoffice-bin_7_4;
```
