From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen unlocking broken by recent pam changes (in most lockers)
Date: Thu, 03 Feb 2022 18:33:00 +0000
Message-ID: <157112.c1029282194@nixpkgs.nixlore.dev>
In-Reply-To: <157112@nixpkgs.nixlore.dev>
References: <157112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1029282194
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use swaylock as well and with this fix it works normally again

After much testing I still have the same issue, both with and without the pam fix I referenced in my first post.  
I keep getting this line in my swaylog:
```
[pam.c:101] pam_authenticate failed: invalid credentials
```

I suppose I'll make a new issue since others (@jvanbruegge) says this works for them.
