From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Mon, 27 Jan 2025 19:55:09 +0000
Message-ID: <225743.c2616761482@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2616761482
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately the camera doesn't work on my `Dell XPS 9320` with the patch

Sadly it is not a silver bullet, it probably worked for that moment in time for Meteor Lake.

```
~> sudo lspci -k -s 00:05
0000:00:05.0 Multimedia controller: Intel Corporation Meteor Lake IPU (rev 04)
        Subsystem: Dell Device 0c6b
        Kernel driver in use: intel-ipu6
        Kernel modules: intel_ipu6
```
