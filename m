From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Wed, 05 Jan 2022 16:39:34 +0000
Message-ID: <147786.c1005886957@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-1005886957
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura Are you sure that's from `asusd` from the latest version of this PR? The logs look like this for me:

```
Jan 05 15:20:04 nixos systemd[1]: Stopped ASUS Notebook Control.
Jan 05 15:20:04 nixos systemd[1]: asusd.service: Deactivated successfully.
Jan 05 15:20:04 nixos systemd[1]: Stopping ASUS Notebook Control...
Jan 05 15:20:04 nixos asusd[1185]: INFO: rog-supported v4.0.0
Jan 05 15:20:04 nixos asusd[1185]: INFO:  rog-profiles v1.1.3
Jan 05 15:20:04 nixos asusd[1185]: INFO:      rog-dbus v4.0.2
Jan 05 15:20:04 nixos asusd[1185]: INFO:      rog-aura v1.1.0
Jan 05 15:20:04 nixos asusd[1185]: INFO:     rog-anime v1.3.0
Jan 05 15:20:04 nixos asusd[1185]: INFO:        daemon v4.0.7
Jan 05 15:20:04 nixos systemd[1]: Started ASUS Notebook Control.
```

Which would suggest that systemd is stopping it (for some reason)
