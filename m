From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 02:29:00 +0000
Message-ID: <160252.c1041029599@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041029599
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gssddp failed due to a failed test. Also not a regression from nixos-unstable.

```
Bail out! GLib-GIO-FATAL-CRITICAL: g_inet_address_to_string: assertion 'G_IS_INET_ADDRESS (address)' failed
stderr:

(/private/tmp/nix-build-gssdp-1.4.0.1.drv-0/gssdp-1.4.0.1/build/tests/test-functional:72721): GLib-GIO-CRITICAL **: 02:17:51.523: g_inet_address_to_string: assertion 'G_I>
```
