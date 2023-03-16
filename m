From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20220418 -> 20230301
Date: Thu, 16 Mar 2023 01:15:28 +0000
Message-ID: <221368.c1471125481@nixpkgs.nixlore.dev>
In-Reply-To: <221368@nixpkgs.nixlore.dev>
References: <221368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221368#issuecomment-1471125481
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checkPhase for this is taking forever. It's stuck here 
> building mbuffer-20230301 (checkPhase): ./mbuffer -i test.tar -p10 | ./mbuffer -q -P 90 | openssl md5 > test0.md5

![image](https://user-images.githubusercontent.com/10541219/225484447-296f5a65-bf8b-4010-af5d-a7c590c3ced8.png)
