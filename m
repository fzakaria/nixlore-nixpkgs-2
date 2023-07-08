From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: 1.6.3 -> 1.6.4
Date: Sat, 08 Jul 2023 03:20:00 +0000
Message-ID: <242161.c1626648328@nixpkgs.nixlore.dev>
In-Reply-To: <242161@nixpkgs.nixlore.dev>
References: <242161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242161#issuecomment-1626648328
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `${cinnamon.warpinator}/share/metainfo/org.x.Warpinator.appdata.xml` should now be reproducible with this change.
```
$ cat ./share/metainfo/org.x.Warpinator.appdata.xml | grep release
  <releases>
    <release version="1.6.4" date="1980-01-01"/>
  </releases>
```
Also did an `appstreamcli validate`.
