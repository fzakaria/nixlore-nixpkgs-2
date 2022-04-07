From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] mastodon: fix indexing statuses in elasticsearch
Date: Thu, 07 Apr 2022 12:51:58 +0000
Message-ID: <167699.c1091697616@nixpkgs.nixlore.dev>
In-Reply-To: <167699@nixpkgs.nixlore.dev>
References: <167699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167699#issuecomment-1091697616
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error in step-ca:
```
ca # [   84.768635] step-ca[944]: 2022/04/07 12:26:28 net/http/server.go:3118: http: TLS handshake error from [::1]:42090: EOF
```
