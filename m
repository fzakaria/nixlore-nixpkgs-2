From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrgb: init module
Date: Tue, 27 Sep 2022 18:40:51 +0000
Message-ID: <152791.c1259907259@nixpkgs.nixlore.dev>
In-Reply-To: <152791@nixpkgs.nixlore.dev>
References: <152791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152791#issuecomment-1259907259
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the docbook build is complaining about a missing reference now:
```

/nix/store/bv07yh3g6xfmsby5vzf4v1kbna21h9l8-nixos-manual-combined/manual-combined.xml:86534: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services-hardware-openrgb-enable"
 86530        <listitem>
 86531          <para>
 86532            <link xlink:href="https://gitlab.com/CalcProgrammer1/OpenRGB/-/tree/master">OpenRGB</link>,
 86533            a FOSS tool for controlling RGB lighting. Available as
 86534            <link linkend="opt-services-hardware-openrgb-enable">services.hardware.openrgb.enable</link>.
 86535          </para>
 86536        </listitem>

/nix/store/bv07yh3g6xfmsby5vzf4v1kbna21h9l8-nixos-manual-combined/manual-combined.xml fails to validate
```
