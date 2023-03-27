From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 11:50:55 +0000
Message-ID: <207248.c1485004517@nixpkgs.nixlore.dev>
In-Reply-To: <207248@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#issuecomment-1485004517
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
mars 27 13:50:19 media nginx-pre-start[24643]: nginx: [emerg] "listen" directive "proxy_protocol" parameter is incompatible with "quic" in /nix/store/9cajajyz8ygn4z2knhzg77wzp3bmv0gc-nginx>
```

This breaks PROXY protocol. Uncertain if it was already like this before (?).
