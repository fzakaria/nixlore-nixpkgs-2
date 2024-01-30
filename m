From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 30 Jan 2024 10:32:23 +0000
Message-ID: <225743.c1916544631@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1916544631
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I got this to work with firefox 122, after enabling that option, as described in https://copr.fedorainfracloud.org/coprs/jwrdegoede/ipu6-softisp/.

Chrom{e,ium} still seems to be blocked on https://chromium-review.googlesource.com/c/chromium/src/+/3308882.

[Michael Olbrich last years' FOSDEM talk](https://archive.fosdem.org/2023/schedule/event/om_chromium/) gives some more context on the situation there.
