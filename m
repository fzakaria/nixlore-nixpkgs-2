From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-feedback: 6.1.0 -> 6.1.1
Date: Sat, 28 May 2022 04:46:04 +0000
Message-ID: <175059.c1140172310@nixpkgs.nixlore.dev>
In-Reply-To: <175059@nixpkgs.nixlore.dev>
References: <175059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175059#issuecomment-1140172310
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that this will not crash if

```vala
appstream_pool.add_extra_data_location ("/some/invalid/path/", AppStream.FormatStyle.METAINFO);
```

is added, so this shouldn't bring regression to non-nixos system.

elementary-feedback is not part of the Pantheon installation (not presented in the module), for switchboard we open https://nixos.org/community.html (`SUPPORT_URL` specified in `/etc/os-release`) instead of this app.
