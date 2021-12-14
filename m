From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: step-ca: access to keys
Date: Tue, 14 Dec 2021 19:15:00 +0000
Message-ID: <150719.c993897217@nixpkgs.nixlore.dev>
In-Reply-To: <150719@nixpkgs.nixlore.dev>
References: <150719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150719#issuecomment-993897217
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like though this is not super easy to fix as the `$CREDENTIALS_DIRECTORY` variable is not known for the configuration file

Small temp fix?:
```
DynamicUser = false;
```
