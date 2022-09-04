From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: use better trick to update the agent TTY
Date: Sun, 04 Sep 2022 10:26:16 +0000
Message-ID: <188543.c1236306384@nixpkgs.nixlore.dev>
In-Reply-To: <188543@nixpkgs.nixlore.dev>
References: <188543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188543#issuecomment-1236306384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea how to prevent the following when building on remove builders?

```
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x0000000001848200.magnesium.1064540': No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: error sending standard options: No agent running
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x0000000000b95200.magnesium.1064542': No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: error sending standard options: No agent running
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x0000000001c3f200.magnesium.1064545': No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: error sending standard options: No agent running
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: failed to create temporary file '/root/.gnupg/.#lk0x000000000128c200.magnesium.1064547': No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
wezterm-20220903-194523-3bb1ed61-vendor.tar.gz> gpg-connect-agent: error sending standard options: No agent running
```
