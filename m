From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Fri, 03 Jun 2022 03:43:03 +0000
Message-ID: <176025.c1145554365@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1145554365
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't follow what the issue with `dynamicUser` was, but this PR works for me with the changes [suggsted here](https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-1053548455)
```
users.users.mautrix-whatsapp = {
  isSystemUser = true;
  group = "mautrix-whatsapp";
  home = dataDir;
};

users.groups.mautrix-whatsapp = { };
```
