From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.emulateApp is bringing very old revisions of android images
Date: Wed, 03 May 2023 12:54:49 +0000
Message-ID: <226133.c1532981425@nixpkgs.nixlore.dev>
In-Reply-To: <226133@nixpkgs.nixlore.dev>
References: <226133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226133#issuecomment-1532981425
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hadilq I'm not sure why you say "it doesn't seem to be related to the revisions we have in the `androidenv` directory". I see [this line in `androidenv/repo.json`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/androidenv/repo.json#L15170) which is specifying revision 2 for API level 26.

But on the [official website](https://developer.android.com/tools/releases/platforms#8.0) I *also* see revision 2 listed for API level 26 (in connection with Android 8.0). 

@camoles I'm not at all familiar with android development, so maybe I'm missing something here. But what is revision 16? Is it possible that's referring to something else?
