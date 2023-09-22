From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 22 Sep 2023 15:14:55 +0000
Message-ID: <225743.c1731593624@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1731593624
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated all ipu6 related packages, the ipu6-camera-bins repo has changed considerably compared to what's currently packaged in nixpkgs. Everything builds but unfortunately my camera doesn't work after these changes. If anyone wants to try it out (and debug) here's all the changes: https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates

I'm using a Thinkpad X1 Carbon Gen 11.

cc @mweinelt
