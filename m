From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vector: broken geoip support
Date: Wed, 28 Jun 2023 09:03:57 +0000
Message-ID: <239127.c1611038090@nixpkgs.nixlore.dev>
In-Reply-To: <239127@nixpkgs.nixlore.dev>
References: <239127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239127#issuecomment-1611038090
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/etc/vector/vector.toml` contains:

```toml
[enrichment_tables.geoip]
type = "geoip"
path = "/opt/geoip/GeoLite2-City.mmdb"
locale = "en"
```

works now ... strange
