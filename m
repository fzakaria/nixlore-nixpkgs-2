From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.97 -> 0.98
Date: Wed, 18 Aug 2021 01:35:48 +0000
Message-ID: <134564.r732358858@nixpkgs.nixlore.dev>
In-Reply-To: <134564@nixpkgs.nixlore.dev>
References: <134564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134564#pullrequestreview-732358858
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good to me, very small diff: https://github.com/shutter-project/shutter/compare/v0.97...v0.98.

Only bugfixes and no breaking change.

> Fixes:
> - show main window when launching Shutter and an instance is already running
> - in selection mode allow to move the selection
> - in selection mode allow to trigger the screenshot with doubleclick
> - fix the Print button
> - when uploading a screenshot via FTP, copying the URL to clipboard is now functional
> - fix the "Torn paper" and "Watermark" plugins

Builds and works (tested screenshot taking and image editing).

![](https://user-images.githubusercontent.com/20080233/129822139-d5da45b5-bdd3-4e5a-ac4e-38ea4aeae10f.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
