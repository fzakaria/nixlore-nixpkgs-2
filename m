From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DBeaver cannot show spatial data
Date: Sat, 04 Dec 2021 22:13:19 +0000
Message-ID: <148631.c986100871@nixpkgs.nixlore.dev>
In-Reply-To: <148631@nixpkgs.nixlore.dev>
References: <148631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148631#issuecomment-986100871
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the error and have fixed it. This is how the map now looks with a sample polygon taken from https://postgis.net/docs/ST_GeomFromText.html:

![image](https://user-images.githubusercontent.com/327488/144726062-54bee320-9a21-410d-b547-e83da89f0ece.png)
