From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Decent Sampler
Date: Mon, 19 Jun 2023 01:47:36 +0000
Message-ID: <238499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238499
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Decent Sampler**

I am asking for the standalone app to be packaged.
This way you can just plugin a MIDI keyboard and play music.

I am not asking for automatic VST, VST3, *.so, linking. 
So you can just run the `DecentSampler` binary directly and that is it.

I have tried just running it directly in NixOS but I get this error:
`bash: ./DecentSampler: cannot execute: required file not found`

**Project description**

The Decent Samples plugin is a FREE sample player plugin that allows you to play sample libraries in the DecentSampler format (files with extensions: dspreset and dslibrary). It is available in the following formats:

    - Windows (32-bit/64-bit): VST, VST3, AAX, Standalone
    - Mac (Intel & M1): VST, VST3, AU, AAX, Standalone
    - Linux (Intel 64-bit): VST, VST3, Standalone
    - [iOS: AUv3, Standalone](https://apps.apple.com/us/app/decent-samples/id1530441977)

This app automatically downloads samples from the net, so it needs a mutable directory. 
I currently do not know the default dir, but will update when I figure that out.

**Metadata**

* homepage URL: https://www.decentsamples.com/product/decent-sampler-plugin/
* sources URL: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa?dl=0
* Current Latest Dynamic-linking source URL: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa?dl=1&preview=Decent_Sampler-1.8.12-Linux-Dynamic-x86_64.tar.gz
* license: [not clear at the moment but it clearly states it is a FREE sample player](https://www.decentsamples.com/qa/27/what-license-is-decent-sampler-under)
* platforms: unix, linux, darwin, windows, iOS

**Important Note about Linux builds**

There are two different builds for linux.
One tries to staticly link needed dependencies and the other dynamically.

**Dropbox API downloading**
You need to have `?dl=1` to get the direct download link.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238499
