From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: create a step-ca user
Date: Wed, 15 Dec 2021 20:23:45 +0000
Message-ID: <150886.c995185699@nixpkgs.nixlore.dev>
In-Reply-To: <150886@nixpkgs.nixlore.dev>
References: <150886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150886#issuecomment-995185699
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do need this code after adding a user?
```
          # LocalCredential handles file permission problems arising from the use of DynamicUser.
          LoadCredential = "intermediate_password:${cfg.intermediatePasswordFile}";
...
          DynamicUser = true;
```
