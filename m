From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: error: couldn't find the chunk descriptor
Date: Fri, 10 Dec 2021 10:12:09 +0000
Message-ID: <150025.c990808845@nixpkgs.nixlore.dev>
In-Reply-To: <150025@nixpkgs.nixlore.dev>
References: <150025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150025#issuecomment-990808845
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't get it in the screenshot, but I think this is as close to the root cause as I can find:

```
grub rescue> ls (lvm/crvg-rpool)/boot

error: couldn't find the chunk descriptor.
grub rescue>
```
