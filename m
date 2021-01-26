From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Tue, 26 Jan 2021 18:07:14 +0000
Message-ID: <110863.c767726080@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-767726080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- collectd
- collectd-data
- domoticz
- mosquitto (mosquitto-1)
- mosquitto-2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mosquitto-2:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'lib/CMakeLists.txt'
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'lib/cpp/CMakeLists.txt'
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'src/CMakeLists.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

mosquitto:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'lib/CMakeLists.txt'
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'lib/cpp/CMakeLists.txt'
substituteStream(): WARNING: pattern '/sbin/ldconfig' doesn't match anything in file 'src/CMakeLists.txt'
```
Please check the offending substituteInPlace for typos or changes in source.
