From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.6.4 -> 3.7.0
Date: Thu, 10 Feb 2022 20:55:19 +0000
Message-ID: <158423.c1035506635@nixpkgs.nixlore.dev>
In-Reply-To: <158423@nixpkgs.nixlore.dev>
References: <158423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158423#issuecomment-1035506635
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to add more:
```
    postgresql = postgresql.override { openssl = openssl_3_0; };
    libmysqlclient = libmysqlclient.override { openssl = openssl_3_0; };
```
These parameters have not been tested. By default postfix is built without postgresql and libmysqlclient.
