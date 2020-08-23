From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugin-base doesn't build on master
Date: Sun, 23 Aug 2020 20:15:12 +0000
Message-ID: <96108.c678819483@nixpkgs.nixlore.dev>
In-Reply-To: <96108@nixpkgs.nixlore.dev>
References: <96108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96108#issuecomment-678819483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want `gst_all_1.gst-plugins-base`. The `gst-plugins-base` is unmaintained and insecure ancient branch that ought to be removed: https://github.com/NixOS/nixpkgs/issues/39975
