From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: make Postfix support optional (provided you configure the MTA yourself)
Date: Sun, 13 Dec 2020 20:31:49 +0000
Message-ID: <105397.c744064250@nixpkgs.nixlore.dev>
In-Reply-To: <105397@nixpkgs.nixlore.dev>
References: <105397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105397#issuecomment-744064250
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./release-notes/rl-2103.xml: Not feasibly valid:
Line 256:
   253     <listitem>
   254      <para>
   255       The Mailman NixOS module (<literal>services.mailman</literal>) has a new option
   256       <xref linkend="opt-services.mailman.enablePostfix">services.mailman.enablePostfix</xref>,
   257       defaulting to true, that controls integration with Postfix.
   258      </para>
   259      <para>
     error: text not allowed here;
    expected the element end-tag
```
An `<xref />` has its text generated automatically, if you want to specify it yourself use a `<link>…</link>` :)

This (I think) helpful error message came from going into nixos/doc/manual and running `nix-shell --run make`.
