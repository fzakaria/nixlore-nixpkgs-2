From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Sun, 24 Oct 2021 17:11:32 +0000
Message-ID: <142758.c950360128@nixpkgs.nixlore.dev>
In-Reply-To: <142758@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#issuecomment-950360128
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody please explain me the error message of the test failure: https://github.com/NixOS/nixpkgs/runs/3989793325?check_suite_focus=true
```
manual-combined.xml:75538: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.heisenbridge.enable"
 75534        <listitem>
 75535          <para>
 75536            <link xlink:href="hifi/heisenbridge">heisenbridge</link>,
 75537            a bouncer-style Matrix IRC bridge. Available as
 75538            <link linkend="opt-services.heisenbridge.enable">services.heisenbridge</link>.
 75539          </para>
 75540        </listitem>
```
I don't think I've done anything differently than all the other entries.
