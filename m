From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appgate-sdp: 5.1.2 -> 5.3.2
Date: Thu, 21 Jan 2021 16:50:38 +0000
Message-ID: <110347.c764785984@nixpkgs.nixlore.dev>
In-Reply-To: <110347@nixpkgs.nixlore.dev>
References: <110347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110347#issuecomment-764785984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110347` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- appgate-sdp

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

appgate-sdp:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/opt/' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-resolver.pre'
substituteStream(): WARNING: pattern '/usr/sbin/dnsmasq' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-resolver.pre'
substituteStream(): WARNING: pattern 'InaccessiblePaths=/mnt /srv /boot /media' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-resolver.pre'
substituteStream(): WARNING: pattern '/opt/' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-dumb-resolver.pre'
substituteStream(): WARNING: pattern '/usr/sbin/dnsmasq' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-dumb-resolver.pre'
substituteStream(): WARNING: pattern 'InaccessiblePaths=/mnt /srv /boot /media' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/appgate-dumb-resolver.pre'
substituteStream(): WARNING: pattern '/usr/sbin/dnsmasq' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgatedriver.service'
substituteStream(): WARNING: pattern 'cat' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgatedriver.service'
substituteStream(): WARNING: pattern 'pkill' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgatedriver.service'
substituteStream(): WARNING: pattern '/usr/sbin/dnsmasq' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-dumb-resolver.service'
substituteStream(): WARNING: pattern 'InaccessiblePaths=/mnt /srv /boot /media' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-dumb-resolver.service'
substituteStream(): WARNING: pattern 'cat' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-dumb-resolver.service'
substituteStream(): WARNING: pattern 'pkill' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-dumb-resolver.service'
substituteStream(): WARNING: pattern 'InaccessiblePaths=/mnt /srv /boot /media' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-resolver.service'
substituteStream(): WARNING: pattern 'cat' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-resolver.service'
substituteStream(): WARNING: pattern 'pkill' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/lib/systemd/system/appgate-resolver.service'
substituteStream(): WARNING: pattern 'service appgate-resolver stop' doesn't match anything in file '/nix/store/yr3zkwws4122bk0l8scdv94hvklhvia6-appgate-sdp-5.3.2/opt/appgate/linux/set_dns'
```
Please check the offending substituteInPlace for typos or changes in source.
