From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.18.2
Date: Wed, 31 Mar 2021 15:53:40 +0000
Message-ID: <118147.c811175738@nixpkgs.nixlore.dev>
In-Reply-To: <118147@nixpkgs.nixlore.dev>
References: <118147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118147#issuecomment-811175738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, I've got it running here.

Please run ``nixpkgs-review pr --eval local 118147``. It should stack overflow.

----
not sure why it now works...
```
$ nixpkgs-review pr --eval local 118147
This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 118147` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
<details>
<summary>
1 package built:
</summary>
<ul>
<li>zigbee2mqtt</li>
</ul>
</details>
```
