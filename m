From: "christoph-blessing" <christoph-blessing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 12 Nov 2024 13:20:31 +0000
Message-ID: <225743.c2470514742@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2470514742
X-GitHub-Login: christoph-blessing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated today but still does not work on Dell Latitude 7350 in Firefox, Chromium or Zoom. Zoom shows a camera named "Intel MIPI Camera" but it only shows a black image.

```
ipu6 = {
  enable = true;
  platform = "ipu6epmtl";
};
```
