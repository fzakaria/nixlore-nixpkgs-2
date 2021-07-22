From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 22 Jul 2021 07:02:30 +0000
Message-ID: <130380.c884697344@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-884697344
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Settings app crash when click Universal Access.

Not able to reproduce this yet. :-( Would you like to try running `io.elementary.switchboard` from the terminal and click on Universal Access and see if the terminal ouputs anything unusual? A possible reason for this is that `wingpanel-indicator-a11y` is not available on the system, which I should have packaged in 5be6209d66b08202b14c256eca8bb9159ded4626. :-( 

![2021-07-22 14-54-49 的屏幕截图](https://user-images.githubusercontent.com/20080233/126600312-f18a3568-5c07-48da-8ad3-3a88639977a1.png)
