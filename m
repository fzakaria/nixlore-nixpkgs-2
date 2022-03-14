From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Mon, 14 Mar 2022 15:52:23 +0000
Message-ID: <129707.c1066982706@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-1066982706
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Looks like your interface language is not what you're setting -- if those align does it work?

yes, my system language is en and the training language is de.

when i start with `LANG=de_DE.UTF-8 klavaro` and set all to de, it still don't show the speech button

![Screenshot from 2022-03-14 16-42-11](https://user-images.githubusercontent.com/91113/158208690-c989929c-30c0-43ca-a858-dd4297da4887.png)

When i select language English (C) or English (UK) the button appears. So i guess that's a feature.

Then the speech works, but it's really bad.
