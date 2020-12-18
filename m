From: "jboyens" <jboyens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] console: remove console.extraTTYs option
Date: Fri, 18 Dec 2020 07:30:53 +0000
Message-ID: <107118.c747921022@nixpkgs.nixlore.dev>
In-Reply-To: <107118@nixpkgs.nixlore.dev>
References: <107118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107118#issuecomment-747921022
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, but I think this merge may have broken the manual
```
builder for '/nix/store/wiqqczkab46w5qy7z4mzba35zfc5ihj5-nixos-manual-combined.drv' failed with exit code 3; last 10 log lines:
  manual-combined.xml:89372: element link: validity error : IDREF attribute linkend references an unknown ID "opt-console.extraTTYs"
   89368       </listitem>
   89369            <listitem>
   89370              <para>
   89371           <literal>boot.extraTTYs</literal> renamed to
   89372           <link linkend="opt-console.extraTTYs">console.extraTTYs</link>
   89373               </para>
   89374       </listitem>

  manual-combined.xml fails to validate
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/h1733b92xi0mm1r2d4jy5rhj7j6kvg6c-nixos-manpages.drv' failed to build
```
