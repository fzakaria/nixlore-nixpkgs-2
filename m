From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] create_amis.sh: fix logic for non-zfs amis
Date: Tue, 09 Nov 2021 22:56:52 +0000
Message-ID: <145270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145270
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#137929 unintentionally broken the script for non-zfs images. Since I was heavily focused on testing only the zfs images at the time, it looks like I forgot to test on a reguilar AMI image to ensure I didn't break anything. This should now behave correctly, whether for ZFS or Non ZFS AMIs.


###### Things done

Successfully uploaded ZFS and Non ZFS AMIs with this newly patched script

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145270
base-commit: f5b089b626baa2dcd5560ad77e250fc58a307621
