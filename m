From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sun, 26 Dec 2021 19:21:18 +0000
Message-ID: <94032.c1001230014@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001230014
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR to the latest version 17.4.3! The issues for me are still the same.

I tested with ProRes 422 videos recorded with Atomos Ninja V and i just see a still frame with glitched colors. I also get the "Your GPU memory is full." error. My GPU has 8 GB VRAM.

![Screenshot from 2021-12-26 19-33-07](https://user-images.githubusercontent.com/91113/147417677-27967c45-512d-42d0-b003-7d82425dd467.png)

![Screenshot from 2021-12-26 19-33-44](https://user-images.githubusercontent.com/91113/147417680-6ccdd62b-fb27-491b-a3fa-8855582cb1d0.png)

That issue might be related to the open source amdgpu driver.

>one needs to use the AMDGPU-PRO driver for OpenCL, which (last I checked) isn't in Nixpkgs

There is a PR that needs testers https://github.com/NixOS/nixpkgs/pull/151019

I opened a document to get some structure into the testing results: https://pad.nixnet.services/5sPJSxnyTm65W9dtku1sfg
Please add your test results there with hardware/software combinations.

When the package works as expected, we should also package the studio version in a modular way. Maybe we can get a license key and dongle for free for the maintainers to test it.

Also, the license is quiet cheap for what you get. Totally worth it if you regularly use it or use it professionally. There are licenses on ebay for about 200 euro and 265 euro is the cheapest offer from online stores (https://geizhals.de/blackmagic-design-davinci-resolve-studio-17-deutsch-pc-a2440969.html). At some point this year it was at 200 euro! There is also the bundle with the SPEED EDITOR controller https://www.toneart-shop.de/blackmagic-design-davinci-resolve-speed-editor.html?utm_source=geizhals&utm_medium=cpc&utm_campaign=geizhals. I might buy a license when i decide to use it.
