From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Wed, 09 Mar 2022 16:29:45 +0000
Message-ID: <161837.r904643696@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#pullrequestreview-904643696
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, works

Not fully tested

```
[nix-shell:~/.cache/nixpkgs-review/pr-161837-1]$ appstreamcli status
AppStream Status:
Version: 0.15.2

OS metadata sources:
 Software catalog data
 Group: os-catalog

 Data from locally installed software
 Group: local-metainfo

✘ No OS metadata found. This is unusual.
Other metadata sources:
 Group: flatpak-appcenter-x86_64
  /var/lib/flatpak/appstream/appcenter/x86_64/active
    • Collection XML:  2
  /var/lib/flatpak/appstream/appcenter/x86_64/active/icons
    • Iconsets:
        128x128
        64x64
        flatpak

Summary:
✔ We have information on 66 software components.
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
