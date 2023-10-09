From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2023.10.0 -> 2023.10.1
Date: Mon, 09 Oct 2023 15:21:02 +0000
Message-ID: <259882.c1753214155@nixpkgs.nixlore.dev>
In-Reply-To: <259882@nixpkgs.nixlore.dev>
References: <259882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259882#issuecomment-1753214155
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this while it was building via `nixpkgs-review`:
```
error: hash mismatch importing path '/nix/store/j8jfwxqpg2scxkgl960iap5bsxcbmx00-python3.11-home-assistant-intents-2023.10.2';                     
         specified: sha256:14yf5qgkh6gddvcn6lh2jikklp2v6128v1xdqy2jdfdxzgsihkbc                                                                                                                                                             
         got:       sha256:195s31fbq79iayni4223v0l64mcfvxnlwcn1zav8nr8w6is9ch53 
```
