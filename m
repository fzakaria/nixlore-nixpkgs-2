From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to authenticate with gpg on ssh session with initrd gpgcard option activated
Date: Thu, 10 Dec 2020 21:32:16 +0000
Message-ID: <106563.c742813049@nixpkgs.nixlore.dev>
In-Reply-To: <106563@nixpkgs.nixlore.dev>
References: <106563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-742813049
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And to reiterate, again, `gpg --card-status` **is not meant or expected to work with a forwarded gpg socket**.

Hum, **i'm only talking about the `initrd first stage`** and only that, so using a specific env (initrd stage) with **very limited capacity**, before classic and normal nixos environment with gpg normally configured. To be more clear, this **radically different** from nixos final stage.

Sorry about that, like multiple people, i'm trying, and i'm not alone. 
`gpg --card-status` with `gpg-agent.socket` forwarding (and not the limited `gpg-agent-extra.socket`) seems possible, and there are multiple post on web explaining that, for example : https://blog.alt255.com/post/gpg_forwarding/
