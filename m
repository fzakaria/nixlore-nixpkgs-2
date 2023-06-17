From: "samueljohnson" <samueljohnson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG]: e2fsck has unsupported feature(s): FEATURE_C12
Date: Sat, 17 Jun 2023 11:53:52 +0000
Message-ID: <229450.c1595722226@nixpkgs.nixlore.dev>
In-Reply-To: <229450@nixpkgs.nixlore.dev>
References: <229450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229450#issuecomment-1595722226
X-GitHub-Login: samueljohnson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ditto.

```
Jun 17 13:10:35 asus kernel: scsi 6:0:0:0: Direct-Access     Sony     Storage Media    0100 PQ: 0 ANSI: 4
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] 61523712 512-byte logical blocks: (31.5 GB/29.3 GiB)
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] Write Protect is off
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] Mode Sense: 43 00 00 00
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] No Caching mode page found
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] Assuming drive cache: write through
Jun 17 13:10:35 asus kernel:  sdb: sdb1
Jun 17 13:10:35 asus kernel: sd 6:0:0:0: [sdb] Attached SCSI removable disk
Jun 17 13:10:35 asus systemd[1]: Found device Storage_Media SONY.
Jun 17 13:10:35 asus systemd[1]: Starting File System Check on /dev/disk/by-uuid/05911a4b-d998-4e2c-9bb4-eec762818
7e1...
Jun 17 13:10:35 asus systemd-fsck[1443]: /dev/sdb1 has unsupported feature(s): FEATURE_C12
Jun 17 13:10:35 asus systemd-fsck[1443]: e2fsck: Get a newer version of e2fsck!
Jun 17 13:10:35 asus systemd-fsck[1443]: SONY: ********** WARNING: Filesystem still has errors **********
Jun 17 13:10:35 asus systemd-fsck[1441]: fsck failed with exit status 12.
Jun 17 13:10:35 asus systemd[1]: systemd-fsck@dev-disk-by\x2duuid-05911a4b\x2dd998\x2d4e2c\x2d9bb4\x2deec7628187e1
.service: Main process exited, code=exited, status=1/FAILURE
Jun 17 13:10:35 asus systemd[1]: systemd-fsck@dev-disk-by\x2duuid-05911a4b\x2dd998\x2d4e2c\x2d9bb4\x2deec7628187e1
.service: Failed with result 'exit-code'.
Jun 17 13:10:35 asus systemd[1]: Failed to start File System Check on /dev/disk/by-uuid/05911a4b-d998-4e2c-9bb4-ee
c7628187e1.
Jun 17 13:10:35 asus systemd[1]: Dependency failed for /mnt/sony.
Jun 17 13:10:35 asus systemd[1]: Dependency failed for Local File Systems.
Jun 17 13:10:35 asus systemd[1]: local-fs.target: Job local-fs.target/start failed with result 'dependency'.
Jun 17 13:10:35 asus systemd[1]: local-fs.target: Triggering OnFailure= dependencies.
Jun 17 13:10:35 asus systemd[1]: mnt-sony.mount: Job mnt-sony.mount/start failed with result 'dependency'.
```
