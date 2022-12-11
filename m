From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libre: 2.9.0 -> 3.6.0
Date: Sun, 11 Dec 2022 22:01:33 +0000
Message-ID: <205469.c1345668413@nixpkgs.nixlore.dev>
In-Reply-To: <205469@nixpkgs.nixlore.dev>
References: <205469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205469#issuecomment-1345668413
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break `baresip`:

```
In file included from src/account.c:9:
src/core.h:226:5: error: conflicting types for 'rtpext_decode'; have 'int(struct rtpext *, struct mbuf *)'
226 | int rtpext_decode(struct rtpext *ext, struct mbuf *mb);
       |     ^~~~~~~~~~~~~
```
