From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on google-compute-engine 20190124 => 20200113.0: all binaries are lost
Date: Wed, 01 Dec 2021 14:53:38 +0000
Message-ID: <148127.c983719071@nixpkgs.nixlore.dev>
In-Reply-To: <148127@nixpkgs.nixlore.dev>
References: <148127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148127#issuecomment-983719071
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the failing services:
```
● google-clock-skew-daemon.service                                             
● google-instance-setup.service                                                
● google-network-daemon.service                                                                                  
● google-startup-scripts.service
```

I don't know how useful are the other missing binaries but anyway it looks like there's just an issue in the packaging process
