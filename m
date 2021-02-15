From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] linux >= 5.4.94: No USB devices after suspend
Date: Mon, 15 Feb 2021 19:13:28 +0000
Message-ID: <112060.c779405838@nixpkgs.nixlore.dev>
In-Reply-To: <112060@nixpkgs.nixlore.dev>
References: <112060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112060#issuecomment-779405838
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an attempt to get rid of the problem and being able to update my system I added an overlay with a kernel based on the same sources nixpkgs originally used for linux version 5.4.93, I built it and a day later have realized that I experience the same problems. Could this be due to a recent configuration change?

Edit: I retrieved both configs from the respective commits mentioned at the beginning and they're identical except for the version number. My self build kernel's configuration is also identical to nixpkgs's kernel config from 5.4.93.
