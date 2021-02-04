From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 04 Feb 2021 22:05:08 +0000
Message-ID: <100655.c773633768@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-773633768
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tested portal using proton 5.13. i can confirm that ballisticng works with specifying the game compatibility tool as "steam linux runtime" (i believe this will use the steam scout runtime inside pressure-vessel?)

without compatibility tool:
![image](https://user-images.githubusercontent.com/9281956/106961506-8a19d680-66f2-11eb-973d-6df9e8e1b6dc.png)

with:
![image](https://user-images.githubusercontent.com/9281956/106961649-c1888300-66f2-11eb-8d59-92be60b43160.png)
