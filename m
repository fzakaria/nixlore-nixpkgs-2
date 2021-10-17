From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vopono: init at 0.8.6
Date: Sun, 17 Oct 2021 22:34:03 +0000
Message-ID: <141989.c945206801@nixpkgs.nixlore.dev>
In-Reply-To: <141989@nixpkgs.nixlore.dev>
References: <141989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141989#issuecomment-945206801
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test on my system, with the commercial HMA-VPN provider (needs a payed account):
``` console
$ result/bin/vopono -v exec --provider hma --server france --protocol OpenVPN "curl https://freegeoip.app/xml/"
[...]
namespace vopono_hma_france with pid 12288
Bind /etc/netns/vopono_hma_france/openvpn.log -> /etc/openvpn.log failed: No such file or directory
<Response>
	<IP>138.199.14.149</IP>
	<CountryCode>FR</CountryCode>
	<CountryName>France</CountryName>
	<RegionCode>PAC</RegionCode>
	<RegionName>Provence-Alpes-Côte d&#39;Azur</RegionName>
	<City>Marseille</City>
	<ZipCode>13000</ZipCode>
	<TimeZone>Europe/Paris</TimeZone>
	<Latitude>43.2855</Latitude>
	<Longitude>5.3693</Longitude>
	<MetroCode>0</MetroCode>
</Response>
[...]
```
