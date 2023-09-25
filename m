From: "wueestry" <wueestry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appimage-run: Browser redirect for login not working
Date: Mon, 25 Sep 2023 09:48:21 +0000
Message-ID: <256864.c1733329441@nixpkgs.nixlore.dev>
In-Reply-To: <256864@nixpkgs.nixlore.dev>
References: <256864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256864#issuecomment-1733329441
X-GitHub-Login: wueestry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea, but sadly it didn't work
Just to be sure that I understood you correctly
I modified the automatically created .desktop file
![Screenshot from 2023-09-25 11-41-38](https://github.com/NixOS/nixpkgs/assets/74975295/9052d93e-d320-49a8-8e14-7f4dc98d7d75)
by changing the exec path
![Screenshot from 2023-09-25 11-40-51](https://github.com/NixOS/nixpkgs/assets/74975295/c9563717-6ace-4f7d-9582-d65e8874a727)

I think the app somehow gets a response from the browser, as the following message appeared in the terminal:
```WEB /login-result?ui_locales=en&code=a65RF6cUCG_07NWzssM6NNz6ZkcEkRoeB7yVTjs57t0fQ1gm19CNkm2J2w8mTXZ94Agusbbfj29mR5JIjWVj1Q```
but the login still didn't progress correctly
