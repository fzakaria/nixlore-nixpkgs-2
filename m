From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 09 Nov 2020 20:03:18 +0000
Message-ID: <89775.c724246992@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-724246992
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a bit more verbosity: Some file names are prefixed / contain additional version strings; this one is an exception (and there are some others where the replacement issue may occur every now and then so the generate scripts are really nice to have :)):
```xml
<archives>
<archive>
<!-- Built on: Tue Oct 27 14:25:10 2020. -->
<complete>
<size>14677038</size>
<checksum>80916762df6955f431743066e3568ae65b1b2b2f</checksum>
<url>7c386a739f915f5bd60051f2572c24782388e807.cmake-3.18.1-windows.zip</url>
</complete>
<host-os>windows</host-os>
</archive>
<archive>
<!-- Built on: Tue Oct 27 14:25:07 2020. -->
<complete>
<size>18505815</size>
<checksum>1580deb8fb5d705aefb028413dad1a3a129891fe</checksum>
<url>ba34c321f92f6e6fd696c8354c262c122f56abf8.cmake-3.18.1-darwin.zip</url>
</complete>
<host-os>macosx</host-os>
</archive>
<archive>
<!-- Built on: Tue Oct 27 14:25:05 2020. -->
<complete>
<size>21005945</size>
<checksum>9435bbe2120763871c75c37a365451b48c007fed</checksum>
<url>cmake-3.18.1-linux.zip</url>
</complete>
<host-os>linux</host-os>
</archive>
</archives>
```
