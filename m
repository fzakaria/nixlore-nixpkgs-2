From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 0.10.1 -> 1.0.0 (fixes CVE-2021-3028)
Date: Sun, 17 Jan 2021 12:56:23 +0000
Message-ID: <109569.c761808109@nixpkgs.nixlore.dev>
In-Reply-To: <109569@nixpkgs.nixlore.dev>
References: <109569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109569#issuecomment-761808109
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> hash mismatch in fixed-output derivation '/nix/store/1haqdfxiga6qf0c5pxlxv961agf6yy53-source':
>   wanted: sha256:1yg3p64g817x46c39c66yra02fak7yax25yy7ff56wgw67qpa5rw
>   got:    sha256:14yf71iwgk78nw8w0bpijsnnl4vg3bvxsw3vvypxmbrc1nh0bdha
> ```

@SuperSandro2000 can you help me understand what's causing this and how to fix it? I'm not a user of nixOS and I don't see either SHA256 in the file or even in the whole repository anywhere. Thank you!
