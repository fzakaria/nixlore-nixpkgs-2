From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Tue, 04 May 2021 13:25:25 +0000
Message-ID: <121513.c831939230@nixpkgs.nixlore.dev>
In-Reply-To: <121513@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#issuecomment-831939230
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that Xen was completely broken for months makes me think that nobody is using it, at least on unstable. So I'm not sure it really makes sense to keep an old version around (that presumably nobody is using).

@alyssais  Hehe, maybe I should've awaited some feedback before reworking it. I can restore the PR to the old state that only keeps 4.15 (which would also bring in Grub2 EFI booting support). What do you think?
