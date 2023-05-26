From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reach nixos.org over IPv6
Date: Fri, 26 May 2023 13:57:40 +0000
Message-ID: <233867.c1564435637@nixpkgs.nixlore.dev>
In-Reply-To: <233867@nixpkgs.nixlore.dev>
References: <233867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233867#issuecomment-1564435637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ping` is apparently not a good indicator.  Instead I suggest testing by
```
$ curl -6 nixos.org
Redirecting to https://nixos.org/⏎                                                                                                                                                                                        
```

EDIT: or better yet, use exact URLs and find where the redirect chain breaks (different parts are hosted on different services)
