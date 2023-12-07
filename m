From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 07 Dec 2023 15:07:49 +0000
Message-ID: <225743.c1845515922@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1845515922
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~For everyone that didn't manage to get their webcam working, you can try with my branch https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates and this script for testing https://gist.github.com/andresilva/b019cedbc1f78f34f3537c9d95869639. The script assumes that you have enabled the nixos ipu6 module. I haven't managed to get `v4l2-relayd` working, but the script above can work in "webcam mode" which should make it work on Firefox (the only program I tested). Make sure you run the script before start Firefox, otherwise the webcam will not get detected. Also make sure you stop using the webcam in Firefox before stopping the script otherwise it will not be able to remove the virtual device (not that big a problem anyway).~~

Everything is working now, just test this branch https://github.com/NixOS/nixpkgs/compare/master...andresilva:nixpkgs:ipu6-updates. Will create a PR soon and this should eventually reach the unstable channels.
