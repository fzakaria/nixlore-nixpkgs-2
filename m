From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: apple-silicon
Date: Fri, 19 Nov 2021 08:48:17 +0000
Message-ID: <142946.c973873999@nixpkgs.nixlore.dev>
In-Reply-To: <142946@nixpkgs.nixlore.dev>
References: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946#issuecomment-973873999
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been doing some printing and the `boost::get` that throws is [here](https://github.com/ledger/ledger/blob/ed5886921bcce0d1a261a37aa83bf135259b7d21/src/textual.cc#L112).

I've printed out both of the types `T` and `state.value` and they are the same:

```
T type: PN6ledger9account_tE
state type: PN6ledger9account_tE
```

So why `boost::get` isn't working, I don't know.  Is it worth asking on `boost` upstream for some hints, maybe?
