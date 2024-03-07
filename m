From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 07 Mar 2024 14:49:53 +0000
Message-ID: <225743.c1983668722@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1983668722
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still work on 6.7.6 for you? I'm getting the following error when trying to build this for my XPS 13 Plus:

No, it's broken on 6.7. There's a PR open to ipu6-drivers that fixes it (https://github.com/intel/ipu6-drivers/pull/213), but I haven't tested yet.
