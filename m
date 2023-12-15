From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Fri, 15 Dec 2023 02:29:17 +0000
Message-ID: <231684.c1857173336@nixpkgs.nixlore.dev>
In-Reply-To: <231684@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#issuecomment-1857173336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am planning to use pretalx on NixOS for an event next year and going to collect all fix commits I am going to do in this one comment, to not spam people with mails.

First I got ``Post-processing 'vendored/colorpicker/js/bootstrap-colorpicker.min.js' failed`` which was fixed by updating to [`2023.1.3`](https://github.com/SuperSandro2000/nixpkgs/commit/0b31c065ac2fab39530b5d4067612bf21e9b895f) which is partly based on the ngi work which is also MIT licensed. I haven't looked at the plugins yet, since I am not planning to use them yet, and I still need to validate the update on a life install.
