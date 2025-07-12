From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Sat, 12 Jul 2025 11:48:06 +0000
Message-ID: <225743.c3065121779@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3065121779
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, using the same laptop as @immae and following @CyberT3C instructions, I still have nothing at all.

However I still have a surprising message in dmesg:

```
[   27.233583] ivsc_ace intel_vsc-5db76cf6-0a68-4ed6-9b78-0361635e2447: switch camera to host failed: -110
```

That I'm having since a long time, a time where I know that @immae on similar laptop was having a working camera, so my bet is that there is still something broken (or stuck) at the hardware level.

*edit*: some notes about this specific dmesg error appears on this issue: https://bugzilla.redhat.com/show_bug.cgi?id=2324683
