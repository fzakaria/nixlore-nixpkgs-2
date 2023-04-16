From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unicode character insertion broken with ibus input method
Date: Sun, 16 Apr 2023 20:12:07 +0000
Message-ID: <226526.c1510475704@nixpkgs.nixlore.dev>
In-Reply-To: <226526@nixpkgs.nixlore.dev>
References: <226526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226526#issuecomment-1510475704
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that emoji input (`Ctrl`-`Shift`-`e`) is also borked – it shows the contents of gettext po files instead of emoji:

![image](https://user-images.githubusercontent.com/705123/232339455-4faf0eae-8300-4c58-b943-d8c516976d76.png)

**Edit:** It is actually just a single menu, the Recent menu still works (as badly) as before.
