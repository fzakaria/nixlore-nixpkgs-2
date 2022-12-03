From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make global redirect vhost option accept exceptions
Date: Sat, 03 Dec 2022 18:47:13 +0000
Message-ID: <201867.c1336217081@nixpkgs.nixlore.dev>
In-Reply-To: <201867@nixpkgs.nixlore.dev>
References: <201867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201867#issuecomment-1336217081
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working with this example locations?:
```
  locations."~ ^/example/(folder1|folder2)/" = {
```
or
```
    locations."~ ^/example/" = {
```
