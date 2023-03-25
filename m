From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.15.05 -> 0.15.06
Date: Sat, 25 Mar 2023 21:12:35 +0000
Message-ID: <223098.c1483923379@nixpkgs.nixlore.dev>
In-Reply-To: <223098@nixpkgs.nixlore.dev>
References: <223098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223098#issuecomment-1483923379
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test idea:

```
stress-ng --cpu 1 --vm 1 --hdd 1 --fork 1 --metrics --timeout 1s --tz --matrix 1
```
