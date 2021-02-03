From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 19:00:14 +0000
Message-ID: <100655.c772742972@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772742972
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think there's something wrong with the glibc that's causing it to ignore timezone setting... i noticed this because my swaybar clock was showing the incorrect time (UTC time)

![image](https://user-images.githubusercontent.com/9281956/106795380-dc81c700-660e-11eb-8d45-5c2ccc81212f.png)

edit: confirmed that https://github.com/NixOS/nixpkgs/commit/501965a1f1b753176e9c99103d360f3305100c90 was what broke it
